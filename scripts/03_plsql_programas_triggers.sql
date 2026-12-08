-- =============================================================================
-- PROYECTO DE BASE DE DATOS (SBD1) - GRUPO 7
-- SCRIPT 03: PROGRAMAS ALMACENADOS Y TRIGGERS (PL/SQL)
-- Motor: Oracle Database 21c Express Edition (XE)
-- Descripción: Triggers, procedimientos almacenados, funciones y cursores de
--              referencia (SYS_REFCURSOR) para reglas de integridad y reportes.
-- =============================================================================


-- =============================================================================
-- SECCIÓN 1: ONASSIS TORREALBA
-- =============================================================================

-- [Registrar aquí los bloques PL/SQL (CREATE OR REPLACE TRIGGER / PROCEDURE /
--  FUNCTION) correspondientes a Onassis Torrealba]

-- RI-11: Los ITINERARIOS de cada ciudad en un paquete no pueden sumar una cantidad de tiempo
--        mayor a la cantidad de horas totales de un PAQUETE_TURISTICO ni tampoco pueden ser 0 o null

-- =============================================================================
-- SECCION 1.1: PROCEDURES
-- =============================================================================

--PARA INSERTAR REGISTROS EN ITINERARIOS SE UTILIZA ESTA FUNCION
create or replace procedure sp_ri11_registrar_itinerario (
    p_id_paq_turist in ITINERARIOS.ID_PAQ_TURIST%type,
    p_id_agencia_viajes in ITINERARIOS.ID_AGEN_VIAJES%type,
    p_id_ciudad in ITINERARIOS.ID_CIUDAD%type,
    p_id_pais in ITINERARIOS.ID_PAIS%type,
    p_secuencia in ITINERARIOS.SECUENCIA%type,
    p_estadia_dias in ITINERARIOS.ESTADIA_DIAS%type
)as
    v_duracion_total PAQUETE_TURISTICO.DURACION_TOTAL_DIAS%type;
    v_dias_acumulados number(5);
    v_total_nuevo number(5);
    begin
        if (p_estadia_dias is null) or (p_estadia_dias <= 0) then
            raise_application_error(-20001, 'RI-11: Los dias de estadia no pueden ser null y deben ser mayores a 0');
        end if;

        begin
            select DURACION_TOTAL_DIAS
            into   v_duracion_total
            from   PAQUETE_TURISTICO
            where  id = p_id_paq_turist
            and    ID_AGENCIA_VIAJES = p_id_agencia_viajes;
        exception when no_data_found then
            raise_application_error(-20002, 'RI-11: El paquete turistico(' || p_id_paq_turist || ', agencia ' || p_id_agencia_viajes || ') no existe.');
        end;

        select nvl(sum(ESTADIA_DIAS), 0)
        into v_dias_acumulados
        from ITINERARIOS
        where ID_PAQ_TURIST = p_id_paq_turist
        and ID_AGEN_VIAJES = p_id_agencia_viajes;

        v_total_nuevo := v_dias_acumulados + p_estadia_dias;

        if v_total_nuevo > v_duracion_total then
            raise_application_error(-20003, 'RI-11: La sumatoria de dias (' || v_total_nuevo ||
                                            ') supera la duracion total del paquete (' || v_duracion_total ||
                                            ' dias). Dias disponibles restantes: ' ||
                                            (v_duracion_total - v_dias_acumulados) || '.'
            );
        end if;

        INSERT INTO ITINERARIOS(id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias)
        VALUES                 (p_id_paq_turist, p_id_agencia_viajes, p_id_ciudad, p_id_pais, p_secuencia, p_estadia_dias);
    end;
/

-- RI-13 (CLIENTE Y ASESOR): El asesor asignado a un cliente (si aplica) debe estar activo en
--        AGENCIAS_ASESORES para la agencia propietaria del PAQUETE_TURISTICO en fecha_emision;
--        y el cliente registrado debe existir y pertenecer a la misma agencia en REG_AGENCIAS.
--        Implementado mediante PROCEDIMIENTOS ALMACENADOS (sin triggers DML sobre tablas de
--        Entrada (E) ni Salida (S), siendo PAQUETE_CONTRATOS una tabla de Salida (S)).

create or replace procedure sp_ri13_val_contrato_agencia (
    p_id_agencia_viajes in PAQUETE_CONTRATOS.ID_AGENCIA_VIAJES%type,
    p_nro_reg_client    in PAQUETE_CONTRATOS.NRO_REG_CLIENT%type,
    p_id_asesor         in PAQUETE_CONTRATOS.ID_ASESOR%type default null,
    p_fecha_emision     in PAQUETE_CONTRATOS.FECHA_EMISION%type default trunc(sysdate)
) as
    v_cliente_valido number(1);
    v_asesor_valido  number(1);
    v_fecha_ref      date := trunc(nvl(p_fecha_emision, sysdate));
begin
    -- 1. RI-13 (Cliente): validar existencia y pertenencia en REG_AGENCIAS (INDEX UNIQUE SCAN por nro_cliente)
    select count(*)
    into   v_cliente_valido
    from   REG_AGENCIAS
    where  nro_cliente    = p_nro_reg_client
    and    id_agen_viajes = p_id_agencia_viajes;

    if v_cliente_valido = 0 then
        raise_application_error(
            -20004,
            'RI-13: El registro de cliente (' || p_nro_reg_client ||
            ') no existe o no pertenece a la agencia ' || p_id_agencia_viajes || '.'
        );
    end if;

    -- 2. RI-13 (Asesor): validar pertenencia y vigencia en AGENCIAS_ASESORES (aprovecha idx_agases_ag_as)
    -- Solo se ejecuta si hay asesor asignado (costo cero cuando p_id_asesor IS NULL)
    if p_id_asesor is not null then
        select count(*)
        into   v_asesor_valido
        from   AGENCIAS_ASESORES
        where  id_agencia_viajes = p_id_agencia_viajes
        and    id_asesor_viajes  = p_id_asesor
        and    fecha_inicio     <= v_fecha_ref
        and    (fecha_fin is null or fecha_fin >= v_fecha_ref)
        and    rownum = 1;

        if v_asesor_valido = 0 then
            raise_application_error(
                -20005,
                'RI-13: El asesor (' || p_id_asesor || ') no pertenece o no esta vigente en la agencia ' ||
                p_id_agencia_viajes || ' para la fecha de emision.'
            );
        end if;
    end if;
end;
/

-- PARA INSERTAR REGISTROS EN PAQUETE_CONTRATOS SE UTILIZA ESTE PROCEDIMIENTO
-- (Garantiza RI-13 sin trigger DML sobre tabla de Salida (S); preparado para integrar RI-01 de Lista A)
create or replace procedure sp_registrar_paquete_contrato (
    p_id_paq_turist     in PAQUETE_CONTRATOS.ID_PAQ_TURIST%type,
    p_id_agencia_viajes in PAQUETE_CONTRATOS.ID_AGENCIA_VIAJES%type,
    p_cost_total        in PAQUETE_CONTRATOS.COST_TOTAL%type,
    p_nro_factura       in PAQUETE_CONTRATOS.NRO_FACTURA%type,
    p_nro_reg_client    in PAQUETE_CONTRATOS.NRO_REG_CLIENT%type,
    p_fecha_salida      in PAQUETE_CONTRATOS.FECHA_SALIDA%type,
    p_id_asesor         in PAQUETE_CONTRATOS.ID_ASESOR%type default null,
    p_fecha_emision     in PAQUETE_CONTRATOS.FECHA_EMISION%type default trunc(sysdate),
    p_fecha_aprob       in PAQUETE_CONTRATOS.FECHA_APROB%type default trunc(sysdate),
    p_nro_presupuesto   in PAQUETE_CONTRATOS.NRO_PRESUPUESTO%type default null
) as
    v_nro_presupuesto PAQUETE_CONTRATOS.NRO_PRESUPUESTO%type;
    v_fecha_emision   PAQUETE_CONTRATOS.FECHA_EMISION%type := trunc(nvl(p_fecha_emision, sysdate));
    v_fecha_aprob     PAQUETE_CONTRATOS.FECHA_APROB%type   := trunc(nvl(p_fecha_aprob, sysdate));
begin
    -- Validacion RI-13 (Cliente y Asesor en la agencia del paquete)
    sp_ri13_val_contrato_agencia(
        p_id_agencia_viajes => p_id_agencia_viajes,
        p_nro_reg_client    => p_nro_reg_client,
        p_id_asesor         => p_id_asesor,
        p_fecha_emision     => v_fecha_emision
    );

    -- Validaciones propias del registro de contrato (RI-07 / RI-08 / RI-12)
    if p_cost_total is null or p_cost_total <= 0 then
        raise_application_error(
            -20012,
            'RI-07/RI-12: Error al registrar el paquete contrato: el costo total debe ser mayor a 0.'
        );
    end if;

    if v_fecha_aprob < v_fecha_emision then
        raise_application_error(
            -20012,
            'RI-08/RI-12: Error al registrar el paquete contrato: la fecha de aprobacion no puede ser anterior a la fecha de emision.'
        );
    end if;

    -- [INTEGRACION LISTA A - RI-01]: Descomentar al integrar sp_ri01_val_salida_contrato (Cristian Teran)
    -- sp_ri01_val_salida_contrato(
    --     p_id_paq_turist     => p_id_paq_turist,
    --     p_id_agencia_viajes => p_id_agencia_viajes,
    --     p_fecha_salida      => p_fecha_salida
    -- );

    if p_nro_presupuesto is null then
        v_nro_presupuesto := seq_paq_contrato.nextval;
    else
        v_nro_presupuesto := p_nro_presupuesto;
    end if;

    insert into PAQUETE_CONTRATOS (
        nro_presupuesto,
        id_paq_turist,
        id_agencia_viajes,
        fecha_aprob,
        fecha_emision,
        cost_total,
        nro_factura,
        nro_reg_client,
        id_asesor,
        fecha_salida
    ) values (
        v_nro_presupuesto,
        p_id_paq_turist,
        p_id_agencia_viajes,
        v_fecha_aprob,
        v_fecha_emision,
        p_cost_total,
        p_nro_factura,
        p_nro_reg_client,
        p_id_asesor,
        p_fecha_salida
    );
exception
    when dup_val_on_index then
        raise_application_error(
            -20012,
            'RI-12: Error al registrar el paquete contrato: el numero de factura (' || p_nro_factura ||
            ') o presupuesto (' || v_nro_presupuesto || ') ya existe en PAQUETE_CONTRATOS.'
        );
end;
/

-- RI-17: Un mismo viajero (id_vjro) no puede estar registrado simultaneamente en dos o mas
--        contratos cuyas ventanas de viaje [fecha_salida, fecha_salida + duracion_total_dias]
--        se superpongan total o parcialmente en el tiempo.
--        Implementado mediante PROCEDIMIENTO ALMACENADO (sin trigger DML sobre tabla de
--        Salida (S) DET_PASAJEROS, evitando ORA-04091 y aprovechando el indice idx_detpas_vjro).
-- PARA INSERTAR REGISTROS EN DET_PASAJEROS SE UTILIZA ESTE PROCEDIMIENTO
create or replace procedure sp_ri17_registrar_pasajero (
    p_id_vjro        in DET_PASAJEROS.ID_VJRO%type,
    p_id_pqte_contr  in DET_PASAJEROS.ID_PQTE_CONTR%type,
    p_id_pqte_turist in DET_PASAJEROS.ID_PQTE_TURIST%type,
    p_id_agen_vje    in DET_PASAJEROS.ID_AGEN_VJE%type
) as
    v_fecha_inicio date;
    v_fecha_fin    date;
    v_solapamiento number(1);
begin
    -- 1. Obtener ventana de viaje [fecha_salida, fecha_salida + duracion_total_dias] del contrato destino
    begin
        select trunc(pc.fecha_salida),
               trunc(pc.fecha_salida) + pt.duracion_total_dias
        into   v_fecha_inicio,
               v_fecha_fin
        from   PAQUETE_CONTRATOS pc
        join   PAQUETE_TURISTICO pt
            on pt.id                = pc.id_paq_turist
           and pt.id_agencia_viajes = pc.id_agencia_viajes
        where  pc.nro_presupuesto   = p_id_pqte_contr
        and    pc.id_paq_turist     = p_id_pqte_turist
        and    pc.id_agencia_viajes = p_id_agen_vje;
    exception when no_data_found then
        raise_application_error(
            -20006,
            'RI-17: El paquete contrato (' || p_id_pqte_contr || ', paquete ' ||
            p_id_pqte_turist || ', agencia ' || p_id_agen_vje || ') no existe.'
        );
    end;

    -- 2. Verificar que el viajero no tenga otro contrato con ventana superpuesta
    -- Aprovecha el indice idx_detpas_vjro sobre DET_PASAJEROS(id_vjro) y corta en la primera coincidencia (ROWNUM = 1)
    select count(*)
    into   v_solapamiento
    from   DET_PASAJEROS dp
    join   PAQUETE_CONTRATOS pc
        on pc.nro_presupuesto   = dp.id_pqte_contr
       and pc.id_paq_turist     = dp.id_pqte_turist
       and pc.id_agencia_viajes = dp.id_agen_vje
    join   PAQUETE_TURISTICO pt
        on pt.id                = pc.id_paq_turist
       and pt.id_agencia_viajes = pc.id_agencia_viajes
    where  dp.id_vjro = p_id_vjro
    and    not (
               dp.id_pqte_contr  = p_id_pqte_contr
           and dp.id_pqte_turist = p_id_pqte_turist
           and dp.id_agen_vje    = p_id_agen_vje
           )
    and    trunc(pc.fecha_salida) <= v_fecha_fin
    and    (trunc(pc.fecha_salida) + pt.duracion_total_dias) >= v_fecha_inicio
    and    rownum = 1;

    if v_solapamiento > 0 then
        raise_application_error(
            -20007,
            'RI-17: El viajero (' || p_id_vjro || ') ya posee otro contrato que se solapa con la ventana de viaje (' ||
            to_char(v_fecha_inicio, 'DD/MM/YYYY') || ' al ' || to_char(v_fecha_fin, 'DD/MM/YYYY') || ').'
        );
    end if;

    -- 3. Insertar el pasajero en DET_PASAJEROS
    insert into DET_PASAJEROS (
        id_vjro,
        id_pqte_contr,
        id_pqte_turist,
        id_agen_vje
    ) values (
        p_id_vjro,
        p_id_pqte_contr,
        p_id_pqte_turist,
        p_id_agen_vje
    );
end;
/

-- =============================================================================
-- SECCION 1.2: FUNCTIONS
-- =============================================================================

-- Función utilitaria para calcular dinámicamente la edad en años cumplidos de
-- un viajero a una fecha de referencia (por defecto SYSDATE), utilizada en
-- vistas y reportes (R-01, R-02 y R-13) sin almacenar atributos derivados.
create or replace function fn_calcular_edad_viajero (
    p_fecha_nacimiento in viajeros.fecha_nacimiento%type,
    p_fecha_ref        in date default sysdate
) return number
is
    v_fecha_ref date := trunc(nvl(p_fecha_ref, sysdate));
    v_edad      number(3);
begin
    if p_fecha_nacimiento is null then
        return null;
    end if;

    v_edad := trunc(months_between(v_fecha_ref, trunc(p_fecha_nacimiento)) / 12);

    if v_edad < 0 then
        return 0;
    end if;

    return v_edad;

exception
    when others then
        return null;
end;
/

-- Nota: No se implementan triggers DML sobre tablas de Entrada (E) ni Salida (S).

-- =============================================================================
-- SECCIÓN 2: CRISTIAN TERÁN
-- =============================================================================

-- [Registrar aquí los bloques PL/SQL (CREATE OR REPLACE TRIGGER / PROCEDURE /
--  FUNCTION) correspondientes a Cristian Terán]

--FUNCIONES
create or replace function fn_ri02_convertir_usd_eur (
    p_id_paq_turist     in paquete_contratos.id_paq_turist%type,
    p_id_agencia_viajes in paquete_contratos.id_agencia_viajes%type,
    p_monto_usd         in number,
    p_tasa_cambio       in number
) return number
is
    v_es_europa number;
begin
    -- 1. verificar si el paquete incluye al menos un destino en europa / union europea
    select count(*)
        into v_es_europa
        from itinerarios it, ciudades c, paises pa
        where it.id_ciudad = c.id
        and it.id_pais = c.id_pais
        and c.id_pais = pa.id
        and it.id_paq_turist = p_id_paq_turist
        and it.id_agen_viajes = p_id_agencia_viajes
        and (pa.continente = 'EU' or pa.region_tour = 'EUR');

    -- 2. evaluar si aplica la conversion
    if v_es_europa > 0 then
        -- retorna el monto convertido a euros redondeado a 2 decimales
        return round(p_monto_usd * p_tasa_cambio, 2);
    else
        -- si no incluye destinos de europa, no aplica la conversion
        return null;
    end if;

exception
    when no_data_found then
        return null;

    when others then
        return null;
end;
/

--PROCEDIMIENTOS
create or replace procedure sp_ri09_registrar_precio (
    p_id_paq_turist     in hist_precios.id_paq_turist%type,
    p_id_agencia_viajes in hist_precios.id_agencia_viajes%type,
    p_fecha_inicio      in hist_precios.fecha_inicio%type,
    p_fecha_fin         in hist_precios.fecha_fin%type,
    p_costo_dia         in hist_precios.cost_base_dia%type,
    p_resultado         out varchar2
)
is
    v_solapamiento number;
begin
    if p_costo_dia <= 0 then
        p_resultado := 'error: el costo base por dia debe ser mayor a 0.';
        return;
    end if;

    if p_fecha_fin is not null and p_fecha_fin <= p_fecha_inicio then
        p_resultado := 'error: la fecha de fin debe ser mayor a la fecha de inicio.';
        return;
    end if;

    -- 3. validar que el nuevo intervalo NO se solape con periodos existentes (EXCLUYENDO LA TARIFA ACTIVA)
    select count(*)
      into v_solapamiento
      from hist_precios hp
     where hp.id_paq_turist = p_id_paq_turist
       and hp.id_agencia_viajes = p_id_agencia_viajes
       and hp.fecha_fin is not null 
       and (p_fecha_inicio <= nvl(hp.fecha_fin, to_date('31-12-9999', 'dd-mm-yyyy')))
       and (nvl(p_fecha_fin, to_date('31-12-9999', 'dd-mm-yyyy')) >= hp.fecha_inicio);

    if v_solapamiento > 0 then
        p_resultado := 'error: el nuevo periodo de tarifa se solapa con un periodo existente para este paquete.';
        return;
    end if;

    -- 4. cerrar logicamente la tarifa activa anterior (si existe)
    update hist_precios hp
       set hp.fecha_fin = p_fecha_inicio - 1
     where hp.id_paq_turist = p_id_paq_turist
       and hp.id_agencia_viajes = p_id_agencia_viajes
       and hp.fecha_fin is null;

    -- 5. insertar la nueva tarifa vigente
    insert into hist_precios (
        fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia
    ) values (
        p_fecha_inicio, p_id_paq_turist, p_id_agencia_viajes, p_fecha_fin, p_costo_dia
    );

    p_resultado := 'ok: tarifa registrada y tarifa anterior cerrada correctamente.';

exception
    when dup_val_on_index then
        p_resultado := 'error: violacion del indice unico (ya existe una tarifa activa).';
    when others then
        p_resultado := 'error inesperado: ' || sqlerrm;
end;
/

create or replace procedure sp_ri01_val_salida_contrato (
    p_id_paq_turist     in paquete_contratos.id_paq_turist%type,
    p_id_agencia_viajes in paquete_contratos.id_agencia_viajes%type,
    p_fecha_salida      in paquete_contratos.fecha_salida%type
)
is
    v_existe_calendario number;
    v_existe_tarifa     number;
begin
    -- 1. validar que la fecha de salida no sea en el pasado
    if trunc(p_fecha_salida) < trunc(sysdate) then
        raise_application_error(-20008, 'ri-01: la fecha de salida no puede ser anterior a la fecha actual.');
    end if;

    -- 2. validar que la fecha de salida corresponda al año en curso
    if extract(year from p_fecha_salida) != extract(year from sysdate) then
        raise_application_error(-20009, 'ri-01: la fecha de salida debe corresponder al año en curso.');
    end if;

    -- 3. validar que la fecha exista en el calendario anual para ese paquete y agencia
    select count(*)
      into v_existe_calendario
      from calendario_anual ca
     where ca.id_paq_turist = p_id_paq_turist
       and ca.id_agencia_viajes = p_id_agencia_viajes
       and trunc(ca.fecha_salida) = trunc(p_fecha_salida);

    if v_existe_calendario = 0 then
        raise_application_error(-20010, 'ri-01: la fecha de salida no esta registrada en el calendario anual para este paquete.');
    end if;

    -- 4. validar que exista una tarifa vigente en hist_precios
    select count(*)
      into v_existe_tarifa
      from hist_precios hp
     where hp.id_paq_turist = p_id_paq_turist
       and hp.id_agencia_viajes = p_id_agencia_viajes
       and hp.fecha_fin is null;

    if v_existe_tarifa = 0 then
        raise_application_error(-20011, 'ri-01: no existe una tarifa vigente registrada para este paquete turistico.');
    end if;

    -- si pasa todas las validaciones, el procedimiento termina exitosamente.
    -- la insercion o actualizacion real se hara en sp_registrar_paquete_contrato.

exception
    when others then
        -- relanzamos el error para que el procedimiento principal (lista b) se entere
        raise;
end;
/

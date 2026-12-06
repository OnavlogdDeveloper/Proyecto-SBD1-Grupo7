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

-- Nota: No se implementan triggers DML sobre tablas de Entrada (E) ni Salida (S).

-- =============================================================================
-- SECCIÓN 2: CRISTIAN TERÁN
-- =============================================================================

-- [Registrar aquí los bloques PL/SQL (CREATE OR REPLACE TRIGGER / PROCEDURE /
--  FUNCTION) correspondientes a Cristian Terán]


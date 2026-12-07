-- =============================================================================
-- PROYECTO DE BASE DE DATOS (SBD1) - GRUPO 7
-- SCRIPT 01: ESTRUCTURA FÍSICA DE LA BASE DE DATOS (DDL)
-- Motor: Oracle Database 21c Express Edition (XE)
-- Descripción: Creación de tablas (E, S, E/S), restricciones, secuencias,
--              índices y vistas según el Modelo E-R Ideal.
-- =============================================================================


-- =============================================================================
-- SECCIÓN 1: ONASSIS TORREALBA
-- =============================================================================

-- [Registrar aquí las sentencias CREATE TABLE, ALTER TABLE, CREATE SEQUENCE,
--  CREATE INDEX y CREATE VIEW correspondientes a Onassis Torrealba]

-- 1. AGENCIAS_VIAJES
create table AGENCIAS_VIAJES (
  id                  number   (2)     not null,
  nombre              varchar2(100) not null,
  pagina_web          varchar2(150) not null,
  mision_descripcion  varchar2(500) not null,
  constraint pk_agencias_viajes primary key (id)
);

-- 2. PROVEEDORES
create table PROVEEDORES (
  id_empresa  number   (2)     not null,
  rif         number   (10)    not null,
  nombre      varchar2(100) not null,
  tipo        varchar2(30)  not null,
  constraint pk_proveedores primary key (id_empresa),
  constraint uq_prov_rif    unique (rif),
  constraint chk_prov_tipo  check (tipo in ('LINEAS_AEREAS', 'CRUCEROS', 'ALQUILER_DE_VEHICULO', 'HOTELES'))
);

-- 3. ASESOR_VIAJES
create table ASESOR_VIAJES (
  id             number   (2)     not null,
  doc_identidad  number   (10)    not null,
  nombre         varchar2(50) not null,
  apellido       varchar2(50) not null,
  constraint pk_asesor_viajes     primary key (id),
  constraint uq_asesor_doc_ident  unique (doc_identidad)
);

-- 4. AREAS_INTERES
create table AREAS_INTERES (
  id           number   (2)     not null,
  nombre       varchar2(100) not null,
  descripcion  varchar2(500) not null,
  constraint pk_areas_interes primary key (id)
);

-- 5. SOCIOS_NEGOCIO (RI-08, RI-10)
create table SOCIOS_NEGOCIO (
  fecha_inicio  date   not null,
  id_agencia    number   (2)     not null,
  id_socio      number   (2)     not null,
  fecha_fin     date,
  constraint pk_socios_negocio primary key (fecha_inicio, id_agencia, id_socio),
  constraint fk_soc_agencia    foreign key (id_agencia) references AGENCIAS_VIAJES (id),
  constraint fk_soc_socio      foreign key (id_socio)   references AGENCIAS_VIAJES (id),
  constraint chk_soc_fechas    check (fecha_fin is null or fecha_fin > fecha_inicio),
  constraint chk_soc_orden     check (id_agencia > id_socio)
);

-- 6. AGENCIAS_PROVEEDORES (RI-08)
create table AGENCIAS_PROVEEDORES (
  fecha_inicio       date   not null,
  id_agencia_viajes  number   (2)     not null,
  id_proveedor       number   (2)     not null,
  fecha_fin          date,
  constraint pk_agencias_proveedores primary key (fecha_inicio, id_agencia_viajes, id_proveedor),
  constraint fk_agprov_agencia       foreign key (id_agencia_viajes) references AGENCIAS_VIAJES (id),
  constraint fk_agprov_proveedor     foreign key (id_proveedor)      references PROVEEDORES (id_empresa),
  constraint chk_agprov_fechas       check (fecha_fin is null or fecha_fin > fecha_inicio)
);

-- 7. AGENCIAS_ASESORES (RI-08)
create table AGENCIAS_ASESORES (
  fecha_inicio       date   not null,
  id_agencia_viajes  number   (2)     not null,
  id_asesor_viajes   number   (2)     not null,
  fecha_fin          date,
  constraint pk_agencias_asesores primary key (fecha_inicio, id_agencia_viajes, id_asesor_viajes),
  constraint fk_agases_agencia    foreign key (id_agencia_viajes) references AGENCIAS_VIAJES (id),
  constraint fk_agases_asesor     foreign key (id_asesor_viajes)  references ASESOR_VIAJES (id),
  constraint chk_agases_fechas    check (fecha_fin is null or fecha_fin > fecha_inicio)
);

-- 8. PAQUETE_TURISTICO (RI-07)
create table PAQUETE_TURISTICO (
  id                   number   (2)     not null,
  id_agencia_viajes    number   (2)     not null,
  nombre               varchar2(100) not null,
  descripcion          varchar2(500) not null,
  cantidad_personas    number,
  duracion_total_dias  number   (3)     not null,
  constraint pk_paquete_turistico primary key (id, id_agencia_viajes),
  constraint fk_paq_agencia       foreign key (id_agencia_viajes) references AGENCIAS_VIAJES (id),
  constraint chk_paq_cant_pers    check (cantidad_personas is null or cantidad_personas > 0),
  constraint chk_paq_duracion     check (duracion_total_dias > 0)
);

-- 9. ESPECIALIZACION_DETALLE
create table ESPECIALIZACION_DETALLE (
  id                    number   (2)     not null,
  id_especializacion    number   (2)     not null,
  id_agencia_viajes     number   (2)     not null,
  id_paquete_turistico  number   (2)     not null,
  id_asesor_viajes      number   (2),
  comentarios           varchar2(300),
  constraint pk_especializacion_detalle primary key (id, id_especializacion),
  constraint fk_espdet_especializacion  foreign key (id_especializacion) references AREAS_INTERES (id),
  constraint fk_espdet_agencia          foreign key (id_agencia_viajes)  references AGENCIAS_VIAJES (id),
  constraint fk_espdet_paquete          foreign key (id_paquete_turistico, id_agencia_viajes)
                                        references PAQUETE_TURISTICO (id, id_agencia_viajes),
  constraint fk_espdet_asesor           foreign key (id_asesor_viajes)   references ASESOR_VIAJES (id),
  constraint chk_espdet_paq_ag          check (id_paquete_turistico is null or id_agencia_viajes is not null)
);

-- 10. CALENDARIO_ANUAL
create table CALENDARIO_ANUAL (
  fecha_salida       date          not null,
  id_paq_turist      number   (2)     not null,
  id_agencia_viajes  number   (2)     not null,
  descripcion        varchar2(500),
  constraint pk_calendario_anual primary key (fecha_salida, id_paq_turist, id_agencia_viajes),
  constraint fk_cal_paquete      foreign key (id_paq_turist, id_agencia_viajes)
                                 references PAQUETE_TURISTICO (id, id_agencia_viajes)
);

-- 11. HIST_PRECIOS (RI-07, RI-08, RI-09)
create table HIST_PRECIOS (
  fecha_inicio       date         not null,
  id_paq_turist      number   (2)     not null,
  id_agencia_viajes  number   (2)     not null,
  fecha_fin          date,
  cost_base_dia      number(10,2) not null,
  constraint pk_hist_precios  primary key (fecha_inicio, id_paq_turist, id_agencia_viajes),
  constraint fk_hist_paquete  foreign key (id_paq_turist, id_agencia_viajes)
                              references PAQUETE_TURISTICO (id, id_agencia_viajes),
  constraint chk_hist_fechas  check (fecha_fin is null or fecha_fin > fecha_inicio),
  constraint chk_hist_costo   check (cost_base_dia > 0)
);

-- RI-09 (parcial declarativo): garantiza como máximo una tarifa activa (fecha_fin is null) por paquete
create unique index uq_hist_precio_activo
  on HIST_PRECIOS (
    case when fecha_fin is null then id_paq_turist     end,
    case when fecha_fin is null then id_agencia_viajes end
  );

-- 12. DET_SERVICIOS (RI-06)
create table DET_SERVICIOS (
  id                 number   (2)     not null,
  id_paq_turist      number   (2)     not null,
  id_agencia_viajes  number   (2)     not null,
  tipo_servicio      varchar2(20)  not null,
  comida             char(1),
  descripcion        varchar2(500) not null,
  constraint pk_det_servicios  primary key (id, id_paq_turist, id_agencia_viajes),
  constraint fk_detserv_paq    foreign key (id_paq_turist, id_agencia_viajes)
                               references PAQUETE_TURISTICO (id, id_agencia_viajes),
  constraint chk_detserv_tipo  check (tipo_servicio in ('BOLETOS', 'ALQ_CARROS', 'ALOJAMIENTO')),
  constraint chk_detserv_com   check (comida is null or comida in ('S', 'N'))
);

--SEQUENCES
create sequence seq_agen_viajes
increment by 1
start with 1;

create sequence seq_provedores
increment by 1
start with 1;

create sequence seq_asesor_viajes
increment by 1
start with 1;

create sequence seq_area_interes
increment by 1
start with 1;

create sequence seq_paq_turist
increment by 1
start with 1;

create sequence seq_espe_detalle
increment by 1
start with 1;

create sequence seq_det_servicios
increment by 1
start with 1;

--INDEXES
create index idx_agases_ag_as on AGENCIAS_ASESORES (id_agencia_viajes, id_asesor_viajes);

-- =============================================================================
-- SECCIÓN 2: CRISTIAN TERÁN
-- =============================================================================

-- [Registrar aquí las sentencias CREATE TABLE, ALTER TABLE, CREATE SEQUENCE,
--  CREATE INDEX y CREATE VIEW correspondientes a Cristian Terán]

--CREATE TABLES
create table PAISES(
    id number(2) primary key ,
    nombre varchar2(15) not null unique,
    region_tour varchar2(30) not null,
    nacionalidad varchar2(30) not null,
    continente varchar2(30) not null,
    constraint list_region check(region_tour in ('EUR', 'AMO', 'ANZP', 'AS', 'MCSA', 'USACC')),
    constraint list_continente check(continente in ('EU', 'AS', 'OC', 'AM', 'AF')),
    constraint chk_comb_reg_cont check(
        (region_tour = 'EUR' and continente = 'EU')
        or (region_tour = 'AMO' and continente = 'AF')
        or (region_tour = 'AMO' and continente = 'AS')
        or (region_tour = 'ANZP' and continente = 'OC')
        or (region_tour = 'AS' and continente = 'AS')
        or (region_tour = 'MCSA' and continente = 'AM')
        or (region_tour = 'USACC' and continente = 'AM')
        )
);

create table CLIENTES(
    id_general number(2) primary key,
    nombre varchar2(100) not null,
    doc_identidad_rif number(10) not null unique,
    tipo varchar2(10) not null,
    primer_apellido varchar2(30),
    segundo_apellido varchar2(30),
    constraint tipo_clte check(tipo in ('NATURAL', 'JURIDICO')),
    constraint chk_clte_apellidos check (
      (tipo = 'NATURAL' and primer_apellido is not null) or
      (tipo = 'JURIDICO' and primer_apellido is null and segundo_apellido is null)
    )

);

create table VIAJEROS(
    id_general number(2) primary key,
    primer_nombre varchar2(50) not null,
    primer_apellido varchar2(50) not null,
    segundo_apellido varchar2(50) not null,
    genero char(1) not null,
    fecha_nacimiento date not null,
    segundo_nombre varchar2(50),
    constraint list_genero check (genero in('F', 'M'))
);

create table CIUDADES(
    id number(2) not null,
    id_pais number(2) not null,
    nombre varchar2(30) not null,
    descrip_turist varchar2(100) not null,
    constraint id_ciudad primary key(id, id_pais),
    constraint fk_pais foreign key (id_pais) references PAISES (id)
);

create table PASAPORTES(
    id_viajero number(2) not null,
    id_pais number(2) not null,
    numero number(10) not null,
    constraint pk_pasaporte primary key (id_viajero, id_pais),
    constraint fk_viajero foreign key (id_viajero) references VIAJEROS(id_general),
    constraint fk_pasaport_pais foreign key (id_pais) references PAISES (id),
    constraint unq_pasaporte_nro_pais unique (numero, id_pais),
    constraint chk_numero check ( numero > 0 )
);

--SEQUENCES
create sequence seq_paises
increment by 1
start with 1;

create sequence seq_clientes
increment by 1
start with 1;

create sequence seq_viajeros
increment by 1
start with 1;

create sequence seq_ciudades
increment by 1
start with 1;

--INDEX
create index idx_ciudades_pais on CIUDADES(id_pais);
create index idx_pasaport_pais on PASAPORTES(id_pais);
create index idx_pasaport_vjro on PASAPORTES(id_viajero);

-- =============================================================================
-- SECCIÓN 3: CRISTIAN TERÁN
-- =============================================================================

-- [Registrar aquí las sentencias CREATE TABLE, ALTER TABLE, CREATE SEQUENCE,
--  CREATE INDEX y CREATE VIEW correspondientes a Cristian Terán]

create table ITINERARIOS(
    id_paq_turist number(2) not null,
    id_agen_viajes number(2) not null,
    id_ciudad number(2) not null,
    id_pais number(2) not null,
    secuencia number(3) not null,
    estadia_dias number(3) not null,
    constraint pk_itinerarios primary key (id_ciudad, id_pais, id_paq_turist, id_agen_viajes),
    constraint fk_turist_agen foreign key(id_paq_turist, id_agen_viajes) references PAQUETE_TURISTICO(id, id_agencia_viajes),
    constraint fk_ciu_pais foreign key(id_ciudad, id_pais) references CIUDADES(id, id_pais),
    constraint chk_stadia_dias check (estadia_dias > 0),
    constraint chk_secuencia check (secuencia >= 1),
    constraint unq_seq_itinerario unique (id_paq_turist, id_agen_viajes, secuencia) --evita repeticion en las secuencias
);

create table REG_AGENCIAS(
    id_agen_viajes number(2) not null,
    id_cliente number(2) not null,
    fecha_registro date default sysdate not null,
    nro_cliente number(2) not null unique,
    constraint pk_reg_agencias primary key(id_agen_viajes, id_cliente),
    constraint fk_agen_viajes foreign key(id_agen_viajes) references AGENCIAS_VIAJES(id),
    constraint fk_cliente foreign key(id_cliente) references CLIENTES(id_general)
);

create table REG_PASAJEROS(
    id_agen_viaje number(2) not null,
    id_viajero number(2) not null,
    fecha_registro date default sysdate not null,
    nro_viajero number(2) not null unique,
    constraint pk_reg_pasajero primary key(id_agen_viaje, id_viajero),
    constraint fk_agen_viaje foreign key(id_agen_viaje) references AGENCIAS_VIAJES(id),
    constraint fk_vjro foreign key(id_viajero) references VIAJEROS(id_general)
);

create table PAQUETE_CONTRATOS(
    nro_presupuesto number(2) not null,
    id_paq_turist number(2) not null,
    id_agencia_viajes number(2) not null,
    fecha_aprob date default sysdate not null,
    fecha_emision date default trunc(sysdate) not null,
    cost_total number(8,2) not null,
    nro_factura number(2) not null unique ,
    nro_reg_client number(2) not null,
    id_asesor number(2),
    fecha_salida date not null,
    constraint pk_paq_contr primary key (nro_presupuesto,id_paq_turist,id_agencia_viajes),
    CONSTRAINT chk_paq_cost_total CHECK (cost_total > 0),
    constraint fk_paq_turist_agen_vj foreign key (id_paq_turist,id_agencia_viajes) references PAQUETE_TURISTICO(id,id_agencia_viajes),
    constraint chk_fechas_paq_cont check (fecha_emision <= fecha_aprob AND fecha_aprob <= fecha_salida)
);

create table DET_PASAJEROS(
    id_vjro number(2) not null,
    id_pqte_contr number(2) not null,
    id_pqte_turist number(2) not null,
    id_agen_vje number(2) not null,
    constraint pk_det_pasajero primary key(id_pqte_contr,id_pqte_turist, id_vjro, id_agen_vje),
    constraint fk_viajro foreign key (id_vjro) references VIAJEROS(id_general),
    constraint fk_contr_turst_agen_vjes foreign key (id_pqte_contr, id_pqte_turist, id_agen_vje) references PAQUETE_CONTRATOS(nro_presupuesto,id_paq_turist,id_agencia_viajes)
);

create table VALORACION_VIAJES(
    id_paq_cont number(2) not null,
    id_paq_turistico number(2) not null,
    id_agencia_vjes number(2) not null,
    id_ciudad number(2) not null,
    id_pais number(2) not null,
    valor number(2) not null,
    constraint pk_val_vjes primary key (id_agencia_vjes, id_paq_turistico, id_paq_cont, id_pais, id_ciudad),
    constraint fk_paque_contr foreign key (id_paq_cont, id_paq_turistico, id_agencia_vjes)
    references PAQUETE_CONTRATOS(nro_presupuesto,id_paq_turist,id_agencia_viajes),
    constraint fk_pais_ciu foreign key (id_ciudad, id_pais)
    references CIUDADES(id, id_pais)
);

--INDEXES
create index idx_detpas_vjro on DET_PASAJEROS (id_vjro);

--POSIBLES VIEWS

-- 1. catálogo de paquetes con tarifa vigente (r-01, r-07)
create or replace view vw_catalogo_paquetes as
select
    a.id as id_agencia,
    a.nombre as agencia,
    p.id as id_paquete,
    p.nombre as nombre_paquete,
    p.duracion_total_dias || case when p.duracion_total_dias = 1 then ' día' else ' días' end as duracion,
    case
        when p.cantidad_personas is null then 'cupo abierto / sin límite'
        when p.cantidad_personas = 1    then '1 persona'
        else p.cantidad_personas || ' personas'
    end as capacidad,
    nvl2(hp.cost_base_dia, '$' || to_char(hp.cost_base_dia, 'fm999,990.00') || ' / día', 'sin tarifa vigente') as costo_diario_vigente,
    nvl2(hp.cost_base_dia, '$' || to_char(hp.cost_base_dia * p.duracion_total_dias, 'fm999,990.00'), 'por cotizar') as costo_estimado_total
from paquete_turistico p, agencias_viajes a, hist_precios hp
where a.id = p.id_agencia_viajes
  and hp.id_paq_turist(+) = p.id
  and hp.id_agencia_viajes(+) = p.id_agencia_viajes
  and hp.fecha_fin(+) is null;

-- 2. itinerario detallado por paquete (r-08, r-10)
create or replace view vw_itinerario_detallado as
select
    p.id_agencia_viajes,
    av.nombre as nombre_agencia,
    p.id as id_paquete,
    p.nombre as paquete,
    'parada #' || it.secuencia as orden_visita,
    it.estadia_dias || case when it.estadia_dias = 1 then ' día' else ' días' end as estadia,
    c.nombre as ciudad,
    c.descrip_turist as descripcion_ciudad,
    pa.nombre as pais,
    decode(pa.region_tour,
        'eur',   'europa',
        'amo',   'áfrica y medio oriente',
        'anzp',  'australia, nueva zelanda y pacífico',
        'as',    'asia',
        'mcsa',  'méxico, centroamérica y sudamérica',
        'usacc', 'ee.uu., canadá y caribe',
        pa.region_tour
    ) as region_turistica,
    decode(pa.continente,
        'eu', 'europa',
        'as', 'asia',
        'oc', 'oceanía',
        'am', 'américa',
        'af', 'áfrica',
        pa.continente
    ) as continente
from itinerarios it, paquete_turistico p, ciudades c, paises pa, agencias_viajes av
where p.id = it.id_paq_turist
  and p.id_agencia_viajes = it.id_agen_viajes
  and av.id = p.id_agencia_viajes
  and c.id = it.id_ciudad
  and c.id_pais = it.id_pais
  and pa.id = c.id_pais
order by p.id_agencia_viajes, p.id, it.secuencia;

-- 3. calendario de salidas disponibles (r-09)
create or replace view vw_salidas_disponibles as
select
    a.nombre as agencia,
    p.id as id_paquete,
    p.nombre as paquete,
    to_char(ca.fecha_salida, 'dd/mm/yyyy') as fecha_salida,
    p.duracion_total_dias || case when p.duracion_total_dias = 1 then ' día' else ' días' end as duracion,
    to_char(ca.fecha_salida + p.duracion_total_dias, 'dd/mm/yyyy') as fecha_retorno_estimada,
    nvl(ca.descripcion, 'salida programada sin observaciones adicionales') as detalle_salida
from calendario_anual ca, paquete_turistico p, agencias_viajes a
where p.id = ca.id_paq_turist
  and p.id_agencia_viajes = ca.id_agencia_viajes
  and a.id = p.id_agencia_viajes
  and ca.fecha_salida >= trunc(sysdate)
order by ca.fecha_salida;

-- 4. resumen de contratos y facturación (r-01, r-03)
create or replace view vw_contratos_facturacion as
select
    'pres-' || lpad(pc.nro_presupuesto, 4, '0') as nro_presupuesto,
    'fac-' || lpad(pc.nro_factura, 4, '0') as nro_factura,
    to_char(pc.fecha_emision, 'dd/mm/yyyy') as fecha_emision,
    to_char(pc.fecha_aprob, 'dd/mm/yyyy') as fecha_aprobacion,
    nvl(to_char(pc.fecha_salida, 'dd/mm/yyyy'), 'fecha por definir') as fecha_salida,
    a.nombre as agencia,
    p.nombre as paquete,
    'cli-' || lpad(ra.nro_cliente, 3, '0') as nro_cliente_agencia,
    cl.doc_identidad_rif as documento_rif,
    trim(cl.nombre || ' ' || nvl(cl.primer_apellido, '')) as cliente,
    nvl2(asv.id, asv.nombre || ' ' || asv.apellido, 'sin asesor asignado') as asesor_asignado,
    '$' || to_char(pc.cost_total, 'fm999,990.00') as monto_total
from paquete_contratos pc, agencias_viajes a, paquete_turistico p, reg_agencias ra, clientes cl, asesor_viajes asv
where a.id = pc.id_agencia_viajes
  and p.id = pc.id_paq_turist
  and p.id_agencia_viajes = pc.id_agencia_viajes
  and ra.nro_cliente = pc.nro_reg_client
  and ra.id_agen_viajes = pc.id_agencia_viajes
  and cl.id_general = ra.id_cliente
  and asv.id(+) = pc.id_asesor;

-- 5. manifiesto de viajeros por contrato (r-01, r-08)
create or replace view vw_manifiesto_viajeros as
select
    'pres-' || lpad(dp.id_pqte_contr, 4, '0') as nro_presupuesto,
    dp.id_agen_vje as id_agencia_viajes,
    av.nombre as nombre_agencia_viajes,
    'fac-' || lpad(pc.nro_factura, 4, '0') as nro_factura,
    nvl(to_char(pc.fecha_salida, 'dd/mm/yyyy'), 'fecha por definir') as fecha_salida,
    v.id_general as id_viajero,
    trim(v.primer_nombre || ' ' || nvl(v.segundo_nombre || ' ', '') || v.primer_apellido || ' ' || v.segundo_apellido) as nombre_completo_viajero,
    decode(v.genero, 'f', 'femenino', 'm', 'masculino', v.genero) as genero,
    to_char(v.fecha_nacimiento, 'dd/mm/yyyy') as fecha_nacimiento,
    trunc(months_between(sysdate, v.fecha_nacimiento) / 12) || ' años' as edad_actual
from det_pasajeros dp, paquete_contratos pc, viajeros v, agencias_viajes av
where pc.nro_presupuesto = dp.id_pqte_contr
  and pc.id_paq_turist = dp.id_pqte_turist
  and pc.id_agencia_viajes = dp.id_agen_vje
  and av.id = dp.id_agen_vje
  and v.id_general = dp.id_vjro;

-- 6. ranking de valoraciones por destino (r-12)
create or replace view vw_ranking_destinos as
select
    pa.nombre as pais,
    c.nombre as ciudad,
    count(vv.valor) || case when count(vv.valor) = 1 then ' opinión' else ' opiniones' end as total_valoraciones,
    to_char(round(avg(vv.valor), 2), 'fm90.00') || ' / 10 pts' as promedio_puntuacion,
    min(vv.valor) || ' pts' as puntuacion_minima,
    max(vv.valor) || ' pts' as puntuacion_maxima
from valoracion_viajes vv, ciudades c, paises pa
where c.id = vv.id_ciudad
  and c.id_pais = vv.id_pais
  and pa.id = c.id_pais
group by pa.nombre, c.nombre
order by round(avg(vv.valor), 2) desc;

-- 7. expediente e historial de viajes realizados por viajero (r-02)
create or replace view vw_expediente_viajero as
select
    v.id_general as id_viajero,
    trim(v.primer_nombre || ' ' || nvl(v.segundo_nombre || ' ', '') || v.primer_apellido || ' ' || v.segundo_apellido) as nombre_viajero,
    v.genero,
    v.fecha_nacimiento,
    trunc(months_between(sysdate, v.fecha_nacimiento) / 12) as edad_actual,
    pa.nombre as nacionalidad_pasaporte,
    p.numero as nro_pasaporte,
    rp.nro_viajero as nro_registro_agencia,
    av.nombre as agencia_registro,
    pc.nro_presupuesto,
    pt.nombre as paquete_contratado,
    pc.fecha_salida,
    pc.fecha_salida + pt.duracion_total_dias as fecha_retorno,
    pt.duracion_total_dias,
    case
        when (pc.fecha_salida + pt.duracion_total_dias) < sysdate then 'realizado'
        when pc.fecha_salida > sysdate then 'pendiente'
        else 'en curso'
    end as estado_viaje
from viajeros v, pasaportes p, paises pa, reg_pasajeros rp, agencias_viajes av, det_pasajeros dp, paquete_contratos pc, paquete_turistico pt
where v.id_general = p.id_viajero(+)
  and p.id_pais = pa.id(+)
  and v.id_general = rp.id_viajero(+)
  and rp.id_agen_viaje = av.id(+)
  and v.id_general = dp.id_vjro(+)
  and dp.id_pqte_contr = pc.nro_presupuesto(+)
  and dp.id_pqte_turist = pc.id_paq_turist(+)
  and dp.id_agen_vje = pc.id_agencia_viajes(+)
  and pc.id_paq_turist = pt.id(+)
  and pc.id_agencia_viajes = pt.id_agencia_viajes(+);

-- 8. historial de asesores de viaje de una agencia (r-05)
create or replace view vw_historial_asesores as
select
    av.id as id_agencia,
    av.nombre as agencia,
    a.id as id_asesor,
    a.doc_identidad,
    a.nombre || ' ' || a.apellido as nombre_asesor,
    aa.fecha_inicio,
    aa.fecha_fin,
    case
        when aa.fecha_fin is null or aa.fecha_fin >= trunc(sysdate) then 'activo'
        else 'historico'
    end as estado_vigencia,
    count(pc.nro_presupuesto) as contratos_atendidos
from agencias_viajes av, agencias_asesores aa, asesor_viajes a, paquete_contratos pc
where av.id = aa.id_agencia_viajes
  and aa.id_asesor_viajes = a.id
  and a.id = pc.id_asesor(+)
  and av.id = pc.id_agencia_viajes(+)
group by av.id, av.nombre, a.id, a.doc_identidad, a.nombre, a.apellido, aa.fecha_inicio, aa.fecha_fin;

-- 9. control de viajes concluidos pendientes de valoración (r-13)
create or replace view vw_viajes_pendientes_valoracion as
select
    av.id as id_agencia,
    av.nombre as agencia,
    pc.nro_presupuesto,
    pc.nro_factura,
    pt.nombre as paquete,
    pc.fecha_salida,
    pc.fecha_salida + pt.duracion_total_dias as fecha_retorno,
    pc.fecha_salida + pt.duracion_total_dias + 15 as fecha_limite_valoracion,
    v.id_general as id_viajero,
    v.primer_nombre || ' ' || v.primer_apellido as nombre_viajero
from paquete_contratos pc, agencias_viajes av, paquete_turistico pt, det_pasajeros dp, viajeros v
where pc.id_agencia_viajes = av.id
  and pc.id_paq_turist = pt.id
  and pc.id_agencia_viajes = pt.id_agencia_viajes
  and pc.nro_presupuesto = dp.id_pqte_contr
  and pc.id_paq_turist = dp.id_pqte_turist
  and pc.id_agencia_viajes = dp.id_agen_vje
  and dp.id_vjro = v.id_general
  and (pc.fecha_salida + pt.duracion_total_dias + 15) <= trunc(sysdate)
  and not exists (
        select 1
        from valoracion_viajes vv
        where vv.id_paq_cont = pc.nro_presupuesto
          and vv.id_paq_turistico = pc.id_paq_turist
          and vv.id_agencia_vjes = pc.id_agencia_viajes
  );

-- 10. historial de socios de negocio de una agencia (r-04)
create or replace view vw_historial_socios as
select
    a_socio.id as id_socio,
    a_socio.nombre as nombre_socio,
    a_socio.pagina_web as web_socio,
    a_agencia.id as id_agencia,
    a_agencia.nombre as nombre_agencia,
    sn.fecha_inicio,
    sn.fecha_fin,
    case
        when sn.fecha_fin is null or sn.fecha_fin >= trunc(sysdate) then 'activo'
        else 'historico'
    end as estado_vigencia
from socios_negocio sn, agencias_viajes a_agencia, agencias_viajes a_socio
where sn.id_agencia = a_agencia.id
  and sn.id_socio = a_socio.id;

-- 11. historial de proveedores de una agencia (r-06)
create or replace view vw_historial_proveedores as
select
    av.id as id_agencia,
    av.nombre as agencia,
    p.id_empresa as id_proveedor,
    p.rif,
    p.nombre as nombre_proveedor,
    p.tipo as tipo_proveedor,
    ap.fecha_inicio,
    ap.fecha_fin,
    case
        when ap.fecha_fin is null or ap.fecha_fin >= trunc(sysdate) then 'activo'
        else 'historico'
    end as estado_vigencia
from agencias_proveedores ap, agencias_viajes av, proveedores p
where ap.id_agencia_viajes = av.id
  and ap.id_proveedor = p.id_empresa;

-- 12. histórico de costos y análisis de desempeño (r-11)
create or replace view vw_historico_costos as
select
    a.nombre as agencia,
    p.nombre as paquete,
    hp.fecha_inicio as desde_tarifa,
    hp.fecha_fin as hasta_tarifa,
    hp.cost_base_dia,
    count(pc.nro_presupuesto) as contratos_vendidos,
    nvl(sum(pc.cost_total), 0) as ingresos_totales_usd
from hist_precios hp, paquete_turistico p, agencias_viajes a, paquete_contratos pc
where hp.id_paq_turist = p.id
  and hp.id_agencia_viajes = p.id_agencia_viajes
  and p.id_agencia_viajes = a.id
  and pc.id_paq_turist(+) = p.id
  and pc.id_agencia_viajes(+) = p.id_agencia_viajes
  and pc.fecha_salida(+) >= hp.fecha_inicio
  -- aqui esta la correccion: cambiamos el or por nvl
  and pc.fecha_salida(+) <= nvl(hp.fecha_fin, to_date('31-12-9999', 'dd-mm-yyyy'))
group by a.nombre, p.nombre, hp.fecha_inicio, hp.fecha_fin, hp.cost_base_dia
order by a.nombre, p.nombre, hp.fecha_inicio;

-- 13. vista preparada para la conversión de divisas en reportes (r-01, r-07, r-08)
create or replace view vw_conversion_euros as
select
    pc.nro_presupuesto,
    pc.nro_factura,
    pc.id_paq_turist,
    pc.id_agencia_viajes,
    a.nombre as agencia,
    p.nombre as paquete,
    pc.cost_total as monto_usd,
    fn_ri02_convertir_usd_eur(pc.id_paq_turist, pc.id_agencia_viajes, pc.cost_total, 1.0) as monto_eur_base
from paquete_contratos pc, paquete_turistico p, agencias_viajes a
where pc.id_paq_turist = p.id
  and pc.id_agencia_viajes = p.id_agencia_viajes
  and p.id_agencia_viajes = a.id;

--SEQUENCES

--OPCIONAL
--create sequence seq_reg_agencia
--increment by 1
--start with 1;
--alter sequence seq_reg_agencia restart start with 1;

--OPCIONAL
--create sequence seq_reg_pasajero
--increment by 1
--start with 1;
--alter sequence seq_reg_pasajero restart start with 1;

create sequence seq_paq_contrato
increment by 1
start with 1;




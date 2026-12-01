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
alter sequence seq_agen_viajes restart start with 1;

create sequence seq_provedores
increment by 1
start with 1;
alter sequence seq_provedores restart start with 1;

create sequence seq_asesor_viajes
increment by 1
start with 1;
alter sequence seq_asesor_viajes restart start with 1;

create sequence seq_area_interes
increment by 1
start with 1;
alter sequence seq_area_interes restart start with 1;

create sequence seq_paq_turist
increment by 1
start with 1;
alter sequence seq_paq_turist restart start with 1;

create sequence seq_espe_detalle
increment by 1
start with 1;
alter sequence seq_espe_detalle restart start with 1;

create sequence seq_det_servicios
increment by 1
start with 1;
alter sequence seq_det_servicios restart start with 1;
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
alter sequence seq_paises restart start with 1;

create sequence seq_clientes
increment by 1
start with 1;
alter sequence seq_clientes restart start with 1;

create sequence seq_viajeros
increment by 1
start with 1;
alter sequence seq_viajeros restart start with 1;

create sequence seq_ciudades
increment by 1
start with 1;
alter sequence seq_ciudades restart start with 1;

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

-- 1. Catálogo de paquetes con tarifa vigente
CREATE OR REPLACE VIEW VW_CATALOGO_PAQUETES AS
SELECT
    a.id AS id_agencia,
    a.nombre AS agencia,
    p.id AS id_paquete,
    p.nombre AS nombre_paquete,
    p.duracion_total_dias || CASE WHEN p.duracion_total_dias = 1 THEN ' día' ELSE ' días' END AS duracion,
    CASE
        WHEN p.cantidad_personas IS NULL THEN 'Cupo abierto / Sin límite'
        WHEN p.cantidad_personas = 1    THEN '1 persona'
        ELSE p.cantidad_personas || ' personas'
    END AS capacidad,
    NVL2(hp.cost_base_dia, '$' || TO_CHAR(hp.cost_base_dia, 'FM999,990.00') || ' / día', 'Sin tarifa vigente') AS costo_diario_vigente,
    NVL2(hp.cost_base_dia, '$' || TO_CHAR(hp.cost_base_dia * p.duracion_total_dias, 'FM999,990.00'), 'Por cotizar') AS costo_estimado_total
FROM PAQUETE_TURISTICO p,
     AGENCIAS_VIAJES a,
     HIST_PRECIOS hp
WHERE a.id = p.id_agencia_viajes
  AND hp.id_paq_turist(+) = p.id
  AND hp.id_agencia_viajes(+) = p.id_agencia_viajes
  AND hp.fecha_fin(+) IS NULL;

-- 2. Itinerario detallado por paquete
CREATE OR REPLACE VIEW VW_ITINERARIO_DETALLADO AS
SELECT
    p.id_agencia_viajes,
    av.nombre as nombre_agencia,
    p.id AS id_paquete,
    p.nombre AS paquete,
    'Parada #' || it.secuencia AS orden_visita,
    it.estadia_dias || CASE WHEN it.estadia_dias = 1 THEN ' día' ELSE ' días' END AS estadia,
    c.nombre AS ciudad,
    c.descrip_turist AS descripcion_ciudad,
    pa.nombre AS pais,
    DECODE(pa.region_tour,
        'EUR',   'Europa',
        'AMO',   'África y Medio Oriente',
        'ANZP',  'Australia, Nueva Zelanda y Pacífico',
        'AS',    'Asia',
        'MCSA',  'México, Centroamérica y Sudamérica',
        'USACC', 'EE.UU., Canadá y Caribe',
        pa.region_tour
    ) AS region_turistica,
    DECODE(pa.continente,
        'EU', 'Europa',
        'AS', 'Asia',
        'OC', 'Oceanía',
        'AM', 'América',
        'AF', 'África',
        pa.continente
    ) AS continente
FROM ITINERARIOS it,
     PAQUETE_TURISTICO p,
     CIUDADES c,
     PAISES pa,
     AGENCIAS_VIAJES av
WHERE p.id = it.id_paq_turist
  AND p.id_agencia_viajes = it.id_agen_viajes
  AND av.id = p.id_agencia_viajes
  AND c.id = it.id_ciudad
  AND c.id_pais = it.id_pais
  AND pa.id = c.id_pais
ORDER BY p.id_agencia_viajes, p.id, it.secuencia;

-- 3. Calendario de salidas disponibles
CREATE OR REPLACE VIEW VW_SALIDAS_DISPONIBLES AS
SELECT
    a.nombre AS agencia,
    p.id AS id_paquete,
    p.nombre AS paquete,
    TO_CHAR(ca.fecha_salida, 'DD/MM/YYYY') AS fecha_salida,
    p.duracion_total_dias || CASE WHEN p.duracion_total_dias = 1 THEN ' día' ELSE ' días' END AS duracion,
    TO_CHAR(ca.fecha_salida + p.duracion_total_dias, 'DD/MM/YYYY') AS fecha_retorno_estimada,
    NVL(ca.descripcion, 'Salida programada sin observaciones adicionales') AS detalle_salida
FROM CALENDARIO_ANUAL ca,
     PAQUETE_TURISTICO p,
     AGENCIAS_VIAJES a
WHERE p.id = ca.id_paq_turist
  AND p.id_agencia_viajes = ca.id_agencia_viajes
  AND a.id = p.id_agencia_viajes
  AND ca.fecha_salida >= TRUNC(SYSDATE)
ORDER BY ca.fecha_salida;

-- 4. Resumen de contratos y facturación
CREATE OR REPLACE VIEW VW_CONTRATOS_FACTURACION AS
SELECT
    'PRES-' || LPAD(pc.nro_presupuesto, 4, '0') AS nro_presupuesto,
    'FAC-' || LPAD(pc.nro_factura, 4, '0') AS nro_factura,
    TO_CHAR(pc.fecha_emision, 'DD/MM/YYYY') AS fecha_emision,
    TO_CHAR(pc.fecha_aprob, 'DD/MM/YYYY') AS fecha_aprobacion,
    NVL(TO_CHAR(pc.fecha_salida, 'DD/MM/YYYY'), 'Fecha por definir') AS fecha_salida,
    a.nombre AS agencia,
    p.nombre AS paquete,
    'CLI-' || LPAD(ra.nro_cliente, 3, '0') AS nro_cliente_agencia,
    cl.doc_identidad_rif AS documento_rif,
    TRIM(cl.nombre || ' ' || NVL(cl.primer_apellido, '')) AS cliente,
    NVL2(asv.id, asv.nombre || ' ' || asv.apellido, 'Sin asesor asignado') AS asesor_asignado,
    '$' || TO_CHAR(pc.cost_total, 'FM999,990.00') AS monto_total
FROM PAQUETE_CONTRATOS pc,
     AGENCIAS_VIAJES a,
     PAQUETE_TURISTICO p,
     REG_AGENCIAS ra,
     CLIENTES cl,
     ASESOR_VIAJES asv
WHERE a.id = pc.id_agencia_viajes
  AND p.id = pc.id_paq_turist
  AND p.id_agencia_viajes = pc.id_agencia_viajes
  AND ra.nro_cliente = pc.nro_reg_client
  AND ra.id_agen_viajes = pc.id_agencia_viajes
  AND cl.id_general = ra.id_cliente
  AND asv.id(+) = pc.id_asesor;

-- 5. Manifiesto de viajeros por contrato
CREATE OR REPLACE VIEW VW_MANIFIESTO_VIAJEROS AS
SELECT
    'PRES-' || LPAD(dp.id_pqte_contr, 4, '0') AS nro_presupuesto,
    dp.id_agen_vje AS id_agencia_viajes,
    av.nombre as nombre_agencia_viajes,
    'FAC-' || LPAD(pc.nro_factura, 4, '0') AS nro_factura,
    NVL(TO_CHAR(pc.fecha_salida, 'DD/MM/YYYY'), 'Fecha por definir') AS fecha_salida,
    v.id_general AS id_viajero,
    TRIM(v.primer_nombre || ' ' || NVL(v.segundo_nombre || ' ', '') || v.primer_apellido || ' ' || v.segundo_apellido) AS nombre_completo_viajero,
    DECODE(v.genero, 'F', 'Femenino', 'M', 'Masculino', v.genero) AS genero,
    TO_CHAR(v.fecha_nacimiento, 'DD/MM/YYYY') AS fecha_nacimiento,
    TRUNC(MONTHS_BETWEEN(SYSDATE, v.fecha_nacimiento) / 12) || ' años' AS edad_actual
FROM DET_PASAJEROS dp,
     PAQUETE_CONTRATOS pc,
     VIAJEROS v,
     AGENCIAS_VIAJES av
WHERE pc.nro_presupuesto = dp.id_pqte_contr
  AND av.id = dp.id_agen_vje
  AND pc.id_paq_turist = dp.id_pqte_turist
  AND pc.id_agencia_viajes = dp.id_agen_vje
  AND v.id_general = dp.id_vjro;

-- 6. Ranking de valoraciones por destino
CREATE OR REPLACE VIEW VW_RANKING_DESTINOS AS
SELECT
    pa.nombre AS pais,
    c.nombre AS ciudad,
    COUNT(vv.valor) || CASE WHEN COUNT(vv.valor) = 1 THEN ' opinión' ELSE ' opiniones' END AS total_valoraciones,
    TO_CHAR(ROUND(AVG(vv.valor), 2), 'FM90.00') || ' / 10 pts' AS promedio_puntuacion,
    MIN(vv.valor) || ' pts' AS puntuacion_minima,
    MAX(vv.valor) || ' pts' AS puntuacion_maxima
FROM VALORACION_VIAJES vv,
     CIUDADES c,
     PAISES pa
WHERE c.id = vv.id_ciudad
  AND c.id_pais = vv.id_pais
  AND pa.id = c.id_pais
GROUP BY pa.nombre, c.nombre
ORDER BY ROUND(AVG(vv.valor), 2) DESC;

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
alter sequence seq_paq_contrato restart start with 1;




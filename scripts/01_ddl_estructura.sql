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
  rif         number   (10)º    not null,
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
-- =============================================================================
-- SECCIÓN 2: CRISTIAN TERÁN
-- =============================================================================

-- [Registrar aquí las sentencias CREATE TABLE, ALTER TABLE, CREATE SEQUENCE,
--  CREATE INDEX y CREATE VIEW correspondientes a Cristian Terán]


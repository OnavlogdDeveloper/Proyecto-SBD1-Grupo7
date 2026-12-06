-- =============================================================================
-- PROYECTO DE BASE DE DATOS (SBD1) - GRUPO 7
-- SCRIPT 02: CARGA DE DATOS EN TABLAS DE ENTRADA (DML - INSERTS)
-- Motor: Oracle Database 21c Express Edition (XE)
-- Descripción: Inserción de lotes de datos de prueba y de negocio usando
--              secuencias (.nextval) y procedimientos almacenados.
-- =============================================================================

-- =============================================================================
-- SECCIÓN 1: ONASSIS TORREALBA
-- =============================================================================

-- 1. AGENCIAS_VIAJES (10 registros - usa seq_agen_viajes.nextval)
insert into agencias_viajes (id, nombre, pagina_web, mision_descripcion) values (seq_agen_viajes.nextval, 'Viajes Mundo Azul', 'www.mundoazul.com', 'Ofrecer experiencias inolvidables en cruceros y playas.');
insert into agencias_viajes (id, nombre, pagina_web, mision_descripcion) values (seq_agen_viajes.nextval, 'Tour Operadora Andina', 'www.andinatours.com', 'Especialistas en aventura y montaña en Sudamérica.');
insert into agencias_viajes (id, nombre, pagina_web, mision_descripcion) values (seq_agen_viajes.nextval, 'Europa Premium Travel', 'www.europapremium.com', 'Viajes de lujo y cultura por el viejo continente.');
insert into agencias_viajes (id, nombre, pagina_web, mision_descripcion) values (seq_agen_viajes.nextval, 'Caribe Total', 'www.caribetotal.com', 'Paquetes todo incluido en el Caribe y Cancún.');
insert into agencias_viajes (id, nombre, pagina_web, mision_descripcion) values (seq_agen_viajes.nextval, 'Asia Express Tours', 'www.asiaexpress.com', 'Descubre Asia con guías certificados y paquetes familiares.');
insert into agencias_viajes (id, nombre, pagina_web, mision_descripcion) values (seq_agen_viajes.nextval, 'Safari & Africa', 'www.safariyafrica.com', 'Safaris fotográficos y turismo de aventura en África.');
insert into agencias_viajes (id, nombre, pagina_web, mision_descripcion) values (seq_agen_viajes.nextval, 'Oceanía Adventures', 'www.oceaniaadv.com', 'Explora Australia, Nueva Zelanda y el Pacífico.');
insert into agencias_viajes (id, nombre, pagina_web, mision_descripcion) values (seq_agen_viajes.nextval, 'USA & Canada Tours', 'www.usacanadatours.com', 'Rutas por Norteamérica, ciudades y parques nacionales.');
insert into agencias_viajes (id, nombre, pagina_web, mision_descripcion) values (seq_agen_viajes.nextval, 'Romance & Spa Getaways', 'www.romancespa.com', 'Escapadas románticas y bienestar para parejas.');
insert into agencias_viajes (id, nombre, pagina_web, mision_descripcion) values (seq_agen_viajes.nextval, 'GastroTravel Gourmet', 'www.gastrotravel.com', 'Turismo gastronómico y rutas del vino por el mundo.');
commit;

-- 2. PROVEEDORES (10 registros - usa seq_provedores.nextval)
insert into proveedores (id_empresa, rif, nombre, tipo) values (seq_provedores.nextval, 12345678, 'Avianca', 'LINEAS_AEREAS');
insert into proveedores (id_empresa, rif, nombre, tipo) values (seq_provedores.nextval, 23456789, 'Carnival Cruise Line', 'CRUCEROS');
insert into proveedores (id_empresa, rif, nombre, tipo) values (seq_provedores.nextval, 34567890, 'Hertz Rent a Car', 'ALQUILER_DE_VEHICULO');
insert into proveedores (id_empresa, rif, nombre, tipo) values (seq_provedores.nextval, 45678901, 'Marriott Hotels', 'HOTELES');
insert into proveedores (id_empresa, rif, nombre, tipo) values (seq_provedores.nextval, 56789012, 'Iberia', 'LINEAS_AEREAS');
insert into proveedores (id_empresa, rif, nombre, tipo) values (seq_provedores.nextval, 67890123, 'Royal Caribbean', 'CRUCEROS');
insert into proveedores (id_empresa, rif, nombre, tipo) values (seq_provedores.nextval, 78901234, 'Avis', 'ALQUILER_DE_VEHICULO');
insert into proveedores (id_empresa, rif, nombre, tipo) values (seq_provedores.nextval, 89012345, 'Hilton', 'HOTELES');
insert into proveedores (id_empresa, rif, nombre, tipo) values (seq_provedores.nextval, 90123456, 'LATAM Airlines', 'LINEAS_AEREAS');
insert into proveedores (id_empresa, rif, nombre, tipo) values (seq_provedores.nextval, 11223344, 'Norwegian Cruise', 'CRUCEROS');
commit;

-- 3. ASESOR_VIAJES (10 registros - usa seq_asesor_viajes.nextval)
insert into asesor_viajes (id, doc_identidad, nombre, apellido) values (seq_asesor_viajes.nextval, 1001, 'Carlos', 'Pérez');
insert into asesor_viajes (id, doc_identidad, nombre, apellido) values (seq_asesor_viajes.nextval, 1002, 'María', 'González');
insert into asesor_viajes (id, doc_identidad, nombre, apellido) values (seq_asesor_viajes.nextval, 1003, 'José', 'Rodríguez');
insert into asesor_viajes (id, doc_identidad, nombre, apellido) values (seq_asesor_viajes.nextval, 1004, 'Ana', 'Martínez');
insert into asesor_viajes (id, doc_identidad, nombre, apellido) values (seq_asesor_viajes.nextval, 1005, 'Luis', 'Fernández');
insert into asesor_viajes (id, doc_identidad, nombre, apellido) values (seq_asesor_viajes.nextval, 1006, 'Laura', 'López');
insert into asesor_viajes (id, doc_identidad, nombre, apellido) values (seq_asesor_viajes.nextval, 1007, 'Pedro', 'Sánchez');
insert into asesor_viajes (id, doc_identidad, nombre, apellido) values (seq_asesor_viajes.nextval, 1008, 'Sofía', 'Ramírez');
insert into asesor_viajes (id, doc_identidad, nombre, apellido) values (seq_asesor_viajes.nextval, 1009, 'Diego', 'Torres');
insert into asesor_viajes (id, doc_identidad, nombre, apellido) values (seq_asesor_viajes.nextval, 1010, 'Valentina', 'Flores');
commit;

-- 4. AREAS_INTERES (10 registros - usa seq_area_interes.nextval)
insert into areas_interes (id, nombre, descripcion) values (seq_area_interes.nextval, 'Aventura', 'Deportes extremos, trekking y exploración.');
insert into areas_interes (id, nombre, descripcion) values (seq_area_interes.nextval, 'Celebraciones Especiales', 'Lunas de miel, aniversarios y bodas.');
insert into areas_interes (id, nombre, descripcion) values (seq_area_interes.nextval, 'Cultura & Educación', 'Museos, historia y tours académicos.');
insert into areas_interes (id, nombre, descripcion) values (seq_area_interes.nextval, 'Submarinismo', 'Buceo y snorkel en arrecifes y cuevas.');
insert into areas_interes (id, nombre, descripcion) values (seq_area_interes.nextval, 'Pesca', 'Pesca deportiva en ríos y mares.');
insert into areas_interes (id, nombre, descripcion) values (seq_area_interes.nextval, 'Gastronomía', 'Rutas del vino, comida local y mercados.');
insert into areas_interes (id, nombre, descripcion) values (seq_area_interes.nextval, 'Romance', 'Escapadas para parejas y cenas románticas.');
insert into areas_interes (id, nombre, descripcion) values (seq_area_interes.nextval, 'SPA & Bienestar', 'Retiros de yoga, meditación y spa.');
insert into areas_interes (id, nombre, descripcion) values (seq_area_interes.nextval, 'Turismo familiar', 'Parques temáticos y cruceros familiares.');
insert into areas_interes (id, nombre, descripcion) values (seq_area_interes.nextval, 'Ecoturismo', 'Contacto con la naturaleza y sostenibilidad.');
commit;

-- 5. SOCIOS_NEGOCIO (10 registros - sin sequence)
insert into socios_negocio (fecha_inicio, id_agencia, id_socio, fecha_fin) values (date '2023-01-01', 2, 1, date '2024-01-01');
insert into socios_negocio (fecha_inicio, id_agencia, id_socio, fecha_fin) values (date '2023-02-01', 3, 1, date '2024-02-01');
insert into socios_negocio (fecha_inicio, id_agencia, id_socio, fecha_fin) values (date '2023-03-01', 4, 2, date '2024-03-01');
insert into socios_negocio (fecha_inicio, id_agencia, id_socio, fecha_fin) values (date '2023-04-01', 5, 3, date '2024-04-01');
insert into socios_negocio (fecha_inicio, id_agencia, id_socio, fecha_fin) values (date '2023-05-01', 6, 4, null);
insert into socios_negocio (fecha_inicio, id_agencia, id_socio, fecha_fin) values (date '2023-06-01', 7, 5, null);
insert into socios_negocio (fecha_inicio, id_agencia, id_socio, fecha_fin) values (date '2023-07-01', 8, 6, null);
insert into socios_negocio (fecha_inicio, id_agencia, id_socio, fecha_fin) values (date '2023-08-01', 9, 7, null);
insert into socios_negocio (fecha_inicio, id_agencia, id_socio, fecha_fin) values (date '2023-09-01', 10, 8, null);
insert into socios_negocio (fecha_inicio, id_agencia, id_socio, fecha_fin) values (date '2023-10-01', 10, 9, null);
commit;

-- 6. AGENCIAS_PROVEEDORES (10 registros - sin sequence)
insert into agencias_proveedores (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) values (date '2023-01-01', 1, 1, date '2024-01-01');
insert into agencias_proveedores (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) values (date '2023-02-01', 2, 2, date '2024-02-01');
insert into agencias_proveedores (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) values (date '2023-03-01', 3, 3, date '2024-03-01');
insert into agencias_proveedores (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) values (date '2023-04-01', 4, 4, null);
insert into agencias_proveedores (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) values (date '2023-05-01', 5, 5, null);
insert into agencias_proveedores (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) values (date '2023-06-01', 6, 6, null);
insert into agencias_proveedores (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) values (date '2023-07-01', 7, 7, null);
insert into agencias_proveedores (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) values (date '2023-08-01', 8, 8, null);
insert into agencias_proveedores (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) values (date '2023-09-01', 9, 9, null);
insert into agencias_proveedores (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) values (date '2023-10-01', 10, 10, null);
commit;

-- 7. AGENCIAS_ASESORES (10 registros - fecha_fin null para que RI-13 pase)
insert into agencias_asesores (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) values (date '2023-01-01', 1, 1, null);
insert into agencias_asesores (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) values (date '2023-02-01', 2, 2, null);
insert into agencias_asesores (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) values (date '2023-03-01', 3, 3, null);
insert into agencias_asesores (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) values (date '2023-04-01', 4, 4, null);
insert into agencias_asesores (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) values (date '2023-05-01', 5, 5, null);
insert into agencias_asesores (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) values (date '2023-06-01', 6, 6, null);
insert into agencias_asesores (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) values (date '2023-07-01', 7, 7, null);
insert into agencias_asesores (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) values (date '2023-08-01', 8, 8, null);
insert into agencias_asesores (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) values (date '2023-09-01', 9, 9, null);
insert into agencias_asesores (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) values (date '2023-10-01', 10, 10, null);
commit;

-- 8. PAQUETE_TURISTICO (10 registros - usa seq_paq_turist.nextval)
insert into paquete_turistico (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias) values (seq_paq_turist.nextval, 1, 'Crucero Caribe 7 días', 'Todo incluido por el Caribe.', 2, 7);
insert into paquete_turistico (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias) values (seq_paq_turist.nextval, 2, 'Trekking Machu Picchu', 'Aventura en los Andes.', 4, 5);
insert into paquete_turistico (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias) values (seq_paq_turist.nextval, 3, 'París Romántico', 'Ciudad luz para parejas.', 2, 4);
insert into paquete_turistico (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias) values (seq_paq_turist.nextval, 4, 'Cancún Todo Incluido', 'Playa y diversión.', 4, 6);
insert into paquete_turistico (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias) values (seq_paq_turist.nextval, 5, 'Tokio & Kioto', 'Cultura milenaria.', 3, 8);
insert into paquete_turistico (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias) values (seq_paq_turist.nextval, 6, 'Safari Kenia', 'Fauna salvaje.', 2, 6);
insert into paquete_turistico (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias) values (seq_paq_turist.nextval, 7, 'Australia & NZ', 'Aventura en Oceanía.', 4, 10);
insert into paquete_turistico (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias) values (seq_paq_turist.nextval, 8, 'Ruta 66 USA', 'Parques y ciudades.', 2, 7);
insert into paquete_turistico (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias) values (seq_paq_turist.nextval, 9, 'Spa en Bali', 'Relax y bienestar.', 2, 5);
insert into paquete_turistico (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias) values (seq_paq_turist.nextval, 10, 'Ruta del Vino Toscana', 'Gastronomía y vinos.', 4, 4);
commit;

-- 9. ESPECIALIZACION_DETALLE (10 registros - usa seq_espe_detalle.nextval)
insert into especializacion_detalle (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios) values (seq_espe_detalle.nextval, 1, 1, 1, 1, 'Enfoque en aventura marina.');
insert into especializacion_detalle (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios) values (seq_espe_detalle.nextval, 2, 2, 2, 2, 'Luna de miel en montaña.');
insert into especializacion_detalle (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios) values (seq_espe_detalle.nextval, 3, 3, 3, 3, 'Tour cultural intensivo.');
insert into especializacion_detalle (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios) values (seq_espe_detalle.nextval, 4, 4, 4, 4, 'Buceo en arrecifes.');
insert into especializacion_detalle (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios) values (seq_espe_detalle.nextval, 5, 5, 5, 5, 'Pesca en ríos japoneses.');
insert into especializacion_detalle (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios) values (seq_espe_detalle.nextval, 6, 6, 6, 6, 'Gastronomía local.');
insert into especializacion_detalle (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios) values (seq_espe_detalle.nextval, 7, 7, 7, 7, 'Romance en alta mar.');
insert into especializacion_detalle (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios) values (seq_espe_detalle.nextval, 8, 8, 8, 8, 'Retiro de spa.');
insert into especializacion_detalle (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios) values (seq_espe_detalle.nextval, 9, 9, 9, 9, 'Viaje familiar.');
insert into especializacion_detalle (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios) values (seq_espe_detalle.nextval, 10, 10, 10, 10, 'Ecoturismo.');
commit;

-- 10. CALENDARIO_ANUAL (10 registros - Fechas dinámicas para que SIEMPRE sean del año en curso)
insert into calendario_anual (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) values (trunc(sysdate) + 30, 1, 1, 'Salida proxima.');
insert into calendario_anual (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) values (trunc(sysdate) + 45, 2, 2, 'Salida proxima.');
insert into calendario_anual (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) values (trunc(sysdate) + 60, 3, 3, 'Salida proxima.');
insert into calendario_anual (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) values (trunc(sysdate) + 75, 4, 4, 'Salida proxima.');
insert into calendario_anual (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) values (trunc(sysdate) + 90, 5, 5, 'Salida proxima.');
insert into calendario_anual (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) values (trunc(sysdate) + 105, 6, 6, 'Salida proxima.');
insert into calendario_anual (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) values (trunc(sysdate) + 120, 7, 7, 'Salida proxima.');
insert into calendario_anual (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) values (trunc(sysdate) + 135, 8, 8, 'Salida proxima.');
insert into calendario_anual (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) values (trunc(sysdate) + 150, 9, 9, 'Salida proxima.');
insert into calendario_anual (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) values (trunc(sysdate) + 165, 10, 10, 'Salida proxima.');
commit;

-- 11. HIST_PRECIOS (10 registros - INVOCANDO PROCEDIMIENTO RI-09)
declare
    v_res varchar2(200);
begin
    sp_ri09_registrar_precio(1, 1, date '2023-01-01', date '2023-12-31', 150.00, v_res);
    sp_ri09_registrar_precio(2, 2, date '2023-01-01', null, 200.00, v_res);
    sp_ri09_registrar_precio(3, 3, date '2023-01-01', date '2023-12-31', 180.00, v_res);
    sp_ri09_registrar_precio(4, 4, date '2023-01-01', null, 220.00, v_res);
    sp_ri09_registrar_precio(5, 5, date '2023-01-01', date '2023-12-31', 250.00, v_res);
    sp_ri09_registrar_precio(6, 6, date '2023-01-01', null, 300.00, v_res);
    sp_ri09_registrar_precio(7, 7, date '2023-01-01', date '2023-12-31', 280.00, v_res);
    sp_ri09_registrar_precio(8, 8, date '2023-01-01', null, 190.00, v_res);
    sp_ri09_registrar_precio(9, 9, date '2023-01-01', date '2023-12-31', 210.00, v_res);
    sp_ri09_registrar_precio(10, 10, date '2023-01-01', null, 260.00, v_res);
    commit;
end;
/

-- 12. DET_SERVICIOS (10 registros - usa seq_det_servicios.nextval)
insert into det_servicios (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion) values (seq_det_servicios.nextval, 1, 1, 'BOLETOS', 'S', 'Vuelo ida y vuelta.');
insert into det_servicios (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion) values (seq_det_servicios.nextval, 2, 2, 'ALOJAMIENTO', 'N', 'Hotel 4 estrellas.');
insert into det_servicios (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion) values (seq_det_servicios.nextval, 3, 3, 'ALQ_CARROS', 'N', 'Auto compacto.');
insert into det_servicios (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion) values (seq_det_servicios.nextval, 4, 4, 'BOLETOS', 'S', 'Tren panorámico.');
insert into det_servicios (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion) values (seq_det_servicios.nextval, 5, 5, 'ALOJAMIENTO', 'S', 'Ryokan tradicional.');
insert into det_servicios (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion) values (seq_det_servicios.nextval, 6, 6, 'ALQ_CARROS', 'N', '4x4 safari.');
insert into det_servicios (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion) values (seq_det_servicios.nextval, 7, 7, 'BOLETOS', 'S', 'Vuelo interno.');
insert into det_servicios (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion) values (seq_det_servicios.nextval, 8, 8, 'ALOJAMIENTO', 'N', 'Motel ruta.');
insert into det_servicios (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion) values (seq_det_servicios.nextval, 9, 9, 'ALQ_CARROS', 'N', 'Auto de lujo.');
insert into det_servicios (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion) values (seq_det_servicios.nextval, 10, 10, 'BOLETOS', 'S', 'Catamarán.');
commit;


-- =============================================================================
-- SECCIÓN 2: CRISTIAN TERÁN
-- =============================================================================

-- 13. PAISES (10 registros - usa seq_paises.nextval)
insert into paises (id, nombre, region_tour, nacionalidad, continente) values (seq_paises.nextval, 'Venezuela', 'MCSA', 'Venezolano', 'AM');
insert into paises (id, nombre, region_tour, nacionalidad, continente) values (seq_paises.nextval, 'España', 'EUR', 'Español', 'EU');
insert into paises (id, nombre, region_tour, nacionalidad, continente) values (seq_paises.nextval, 'Italia', 'EUR', 'Italiano', 'EU');
insert into paises (id, nombre, region_tour, nacionalidad, continente) values (seq_paises.nextval, 'Japón', 'AS', 'Japonés', 'AS');
insert into paises (id, nombre, region_tour, nacionalidad, continente) values (seq_paises.nextval, 'Kenia', 'AMO', 'Keniano', 'AF');
insert into paises (id, nombre, region_tour, nacionalidad, continente) values (seq_paises.nextval, 'Australia', 'ANZP', 'Australiano', 'OC');
insert into paises (id, nombre, region_tour, nacionalidad, continente) values (seq_paises.nextval, 'Estados Unidos', 'USACC', 'Estadounidense', 'AM');
insert into paises (id, nombre, region_tour, nacionalidad, continente) values (seq_paises.nextval, 'México', 'MCSA', 'Mexicano', 'AM');
insert into paises (id, nombre, region_tour, nacionalidad, continente) values (seq_paises.nextval, 'Egipto', 'AMO', 'Egipcio', 'AF');
insert into paises (id, nombre, region_tour, nacionalidad, continente) values (seq_paises.nextval, 'Francia', 'EUR', 'Francés', 'EU');
commit;

-- 14. CLIENTES (10 registros - usa seq_clientes.nextval)
insert into clientes (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido) values (seq_clientes.nextval, 'Juan', 12345678, 'NATURAL', 'Pérez', 'Gómez');
insert into clientes (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido) values (seq_clientes.nextval, 'María', 23456789, 'NATURAL', 'González', 'Ruiz');
insert into clientes (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido) values (seq_clientes.nextval, 'Pedro', 34567890, 'NATURAL', 'Rodríguez', 'López');
insert into clientes (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido) values (seq_clientes.nextval, 'Ana', 45678901, 'NATURAL', 'Martínez', 'Fernández');
insert into clientes (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido) values (seq_clientes.nextval, 'Luis', 56789012, 'NATURAL', 'Fernández', 'Sánchez');
insert into clientes (id_general, nombre, doc_identidad_rif, tipo) values (seq_clientes.nextval, 'Inversiones El Ávila Express, C.A.', 78901234, 'JURIDICO');
insert into clientes (id_general, nombre, doc_identidad_rif, tipo) values (seq_clientes.nextval, 'Repuestos y Servicios Los Chaguaramos, S.R.L.', 89012345, 'JURIDICO');
insert into clientes (id_general, nombre, doc_identidad_rif, tipo) values (seq_clientes.nextval, 'TecnoSoluciones Caracas, F.P.', 90123456, 'JURIDICO');
insert into clientes (id_general, nombre, doc_identidad_rif, tipo) values (seq_clientes.nextval, 'Panadería y Pastelería La Castellana, C.A.', 67890123, 'JURIDICO');
insert into clientes (id_general, nombre, doc_identidad_rif, tipo) values (seq_clientes.nextval, 'Asociación Civil Vecinos del Parque', 11223344, 'JURIDICO');
commit;

-- 15. VIAJEROS (10 registros - usa seq_viajeros.nextval)
insert into viajeros (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) values (seq_viajeros.nextval, 'Carlos', 'Pérez', 'Gómez', 'M', date '1980-01-01', 'Andrés');
insert into viajeros (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) values (seq_viajeros.nextval, 'María', 'González', 'Ruiz', 'F', date '1985-05-15', 'Isabel');
insert into viajeros (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) values (seq_viajeros.nextval, 'Pedro', 'Rodríguez', 'López', 'M', date '1990-08-20', null);
insert into viajeros (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) values (seq_viajeros.nextval, 'Ana', 'Martínez', 'Fernández', 'F', date '1992-11-30', 'Lucía');
insert into viajeros (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) values (seq_viajeros.nextval, 'Luis', 'Fernández', 'Sánchez', 'M', date '1975-03-10', null);
insert into viajeros (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) values (seq_viajeros.nextval, 'Laura', 'López', 'Ramírez', 'F', date '1988-07-04', 'Beatriz');
insert into viajeros (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) values (seq_viajeros.nextval, 'Pedro', 'Sánchez', 'Torres', 'M', date '1995-12-12', 'José');
insert into viajeros (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) values (seq_viajeros.nextval, 'Sofía', 'Ramírez', 'Flores', 'F', date '2000-02-25', null);
insert into viajeros (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) values (seq_viajeros.nextval, 'Diego', 'Torres', 'Pérez', 'M', date '1982-09-18', 'Alberto');
insert into viajeros (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) values (seq_viajeros.nextval, 'Valentina', 'Flores', 'Gómez', 'F', date '1998-06-08', 'Camila');
commit;

-- 16. CIUDADES (10 registros - usa seq_ciudades.nextval)
insert into ciudades (id, id_pais, nombre, descrip_turist) values (seq_ciudades.nextval, 1, 'Caracas', 'Capital de Venezuela, vibrante y cultural.');
insert into ciudades (id, id_pais, nombre, descrip_turist) values (seq_ciudades.nextval, 2, 'Madrid', 'Capital de España, museos y tapas.');
insert into ciudades (id, id_pais, nombre, descrip_turist) values (seq_ciudades.nextval, 3, 'Roma', 'La ciudad eterna, historia y pasta.');
insert into ciudades (id, id_pais, nombre, descrip_turist) values (seq_ciudades.nextval, 4, 'Tokio', 'Metrópolis moderna y tradición milenaria.');
insert into ciudades (id, id_pais, nombre, descrip_turist) values (seq_ciudades.nextval, 5, 'Nairobi', 'Puerta de entrada a los safaris.');
insert into ciudades (id, id_pais, nombre, descrip_turist) values (seq_ciudades.nextval, 6, 'Sídney', 'Ópera, playas y vida urbana.');
insert into ciudades (id, id_pais, nombre, descrip_turist) values (seq_ciudades.nextval, 7, 'Nueva York', 'La ciudad que nunca duerme.');
insert into ciudades (id, id_pais, nombre, descrip_turist) values (seq_ciudades.nextval, 8, 'Cancún', 'Playas de arena blanca y arrecifes.');
insert into ciudades (id, id_pais, nombre, descrip_turist) values (seq_ciudades.nextval, 9, 'El Cairo', 'Pirámides y legado faraónico.');
insert into ciudades (id, id_pais, nombre, descrip_turist) values (seq_ciudades.nextval, 10, 'París', 'La ciudad de la luz y el amor.');
commit;

-- 17. PASAPORTES (10 registros - sin sequence)
insert into pasaportes (id_viajero, id_pais, numero) values (1, 1, 10000001);
insert into pasaportes (id_viajero, id_pais, numero) values (2, 2, 10000002);
insert into pasaportes (id_viajero, id_pais, numero) values (3, 3, 10000003);
insert into pasaportes (id_viajero, id_pais, numero) values (4, 4, 10000004);
insert into pasaportes (id_viajero, id_pais, numero) values (5, 5, 10000005);
insert into pasaportes (id_viajero, id_pais, numero) values (6, 6, 10000006);
insert into pasaportes (id_viajero, id_pais, numero) values (7, 7, 10000007);
insert into pasaportes (id_viajero, id_pais, numero) values (8, 8, 10000008);
insert into pasaportes (id_viajero, id_pais, numero) values (9, 9, 10000009);
insert into pasaportes (id_viajero, id_pais, numero) values (10, 10, 10000010);
commit;


-- =============================================================================
-- SECCIÓN 3: CRISTIAN TERÁN
-- =============================================================================

-- 18. ITINERARIOS (10 registros - INVOCANDO PROCEDIMIENTO RI-11)
begin
    sp_ri11_registrar_itinerario(1, 1, 8, 8, 1, 7);
    sp_ri11_registrar_itinerario(2, 2, 1, 1, 1, 3);
    sp_ri11_registrar_itinerario(2, 2, 10, 10, 2, 2);
    sp_ri11_registrar_itinerario(3, 3, 10, 10, 1, 4);
    sp_ri11_registrar_itinerario(4, 4, 8, 8, 1, 6);
    sp_ri11_registrar_itinerario(5, 5, 4, 4, 1, 5);
    sp_ri11_registrar_itinerario(5, 5, 3, 3, 2, 3);
    sp_ri11_registrar_itinerario(6, 6, 5, 5, 1, 6);
    sp_ri11_registrar_itinerario(7, 7, 6, 6, 1, 10);
    sp_ri11_registrar_itinerario(8, 8, 7, 7, 1, 7);
    --sp_ri11_registrar_itinerario(9, 9, 1, 1, 1, 10); DA ERROR PORQUE SUPERA EL LIMITE DE DIAS, ENTONCES EL PROCEDIMIENTO FUNCIONA FERFECTO
    sp_ri11_registrar_itinerario(9, 9, 1, 1, 1, 5);
    --sp_ri11_registrar_itinerario(10, 10, 8, 8, 1, 7); DA ERROR PORQUE SUPERA EL LIMITE DE DIAS, ENTONCES EL PROCEDIMIENTO FUNCIONA FERFECTO
    sp_ri11_registrar_itinerario(10, 10, 8, 8, 1, 4);
    commit;
end;
/

-- 19. REG_AGENCIAS (10 registros)
insert into reg_agencias (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) values (1, 1, date '2023-01-10', 11);
insert into reg_agencias (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) values (2, 2, date '2023-02-15', 12);
insert into reg_agencias (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) values (3, 3, date '2023-03-20', 13);
insert into reg_agencias (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) values (4, 4, date '2023-04-25', 14);
insert into reg_agencias (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) values (5, 5, date '2023-05-30', 15);
insert into reg_agencias (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) values (6, 6, date '2023-06-05', 16);
insert into reg_agencias (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) values (7, 7, date '2023-07-10', 17);
insert into reg_agencias (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) values (8, 8, date '2023-08-15', 18);
insert into reg_agencias (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) values (9, 9, date '2023-09-20', 19);
insert into reg_agencias (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) values (10, 10, date '2023-10-25', 20);
commit;

-- 20. REG_PASAJEROS (10 registros)
insert into reg_pasajeros (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) values (1, 1, date '2023-01-15', 21);
insert into reg_pasajeros (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) values (2, 2, date '2023-02-20', 22);
insert into reg_pasajeros (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) values (3, 3, date '2023-03-25', 23);
insert into reg_pasajeros (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) values (4, 4, date '2023-04-30', 24);
insert into reg_pasajeros (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) values (5, 5, date '2023-05-05', 25);
insert into reg_pasajeros (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) values (6, 6, date '2023-06-10', 26);
insert into reg_pasajeros (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) values (7, 7, date '2023-07-15', 27);
insert into reg_pasajeros (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) values (8, 8, date '2023-08-20', 28);
insert into reg_pasajeros (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) values (9, 9, date '2023-09-25', 29);
insert into reg_pasajeros (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) values (10, 10, date '2023-10-30', 30);
commit;

-- 21. PAQUETE_CONTRATOS (10 registros - INVOCANDO PROCEDIMIENTO PRINCIPAL)
begin
    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 1,
        p_id_agencia_viajes => 1,
        p_cost_total        => 1500.00,
        p_nro_factura       => 51,
        p_nro_reg_client    => 11,
        p_fecha_salida      => trunc(sysdate) + 30,
        p_id_asesor         => 1
    );

    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 2,
        p_id_agencia_viajes => 2,
        p_cost_total        => 2000.00,
        p_nro_factura       => 52,
        p_nro_reg_client    => 12,
        p_fecha_salida      => trunc(sysdate) + 45,
        p_id_asesor         => 2
    );

    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 3,
        p_id_agencia_viajes => 3,
        p_cost_total        => 1800.00,
        p_nro_factura       => 53,
        p_nro_reg_client    => 13,
        p_fecha_salida      => trunc(sysdate) + 60,
        p_id_asesor         => 3
    );

    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 4,
        p_id_agencia_viajes => 4,
        p_cost_total        => 2200.00,
        p_nro_factura       => 54,
        p_nro_reg_client    => 14,
        p_fecha_salida      => trunc(sysdate) + 75,
        p_id_asesor         => 4
    );

    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 5,
        p_id_agencia_viajes => 5,
        p_cost_total        => 2500.00,
        p_nro_factura       => 55,
        p_nro_reg_client    => 15,
        p_fecha_salida      => trunc(sysdate) + 90,
        p_id_asesor         => 5
    );

    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 6,
        p_id_agencia_viajes => 6,
        p_cost_total        => 3000.00,
        p_nro_factura       => 56,
        p_nro_reg_client    => 16,
        p_fecha_salida      => trunc(sysdate) + 105,
        p_id_asesor         => 6
    );

    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 7,
        p_id_agencia_viajes => 7,
        p_cost_total        => 2800.00,
        p_nro_factura       => 57,
        p_nro_reg_client    => 17,
        p_fecha_salida      => trunc(sysdate) + 120,
        p_id_asesor         => 7
    );

    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 8,
        p_id_agencia_viajes => 8,
        p_cost_total        => 1900.00,
        p_nro_factura       => 58,
        p_nro_reg_client    => 18,
        p_fecha_salida      => trunc(sysdate) + 135,
        p_id_asesor         => 8
    );

    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 9,
        p_id_agencia_viajes => 9,
        p_cost_total        => 2100.00,
        p_nro_factura       => 59,
        p_nro_reg_client    => 19,
        p_fecha_salida      => trunc(sysdate) + 150,
        p_id_asesor         => 9
    );

    sp_registrar_paquete_contrato(
        p_id_paq_turist     => 10,
        p_id_agencia_viajes => 10,
        p_cost_total        => 2600.00,
        p_nro_factura       => 60,
        p_nro_reg_client    => 20,
        p_fecha_salida      => trunc(sysdate) + 165,
        p_id_asesor         => 10
    );

    commit;
end;
/

-- 22. DET_PASAJEROS (10 registros - INVOCANDO PROCEDIMIENTO RI-17)
begin
    sp_ri17_registrar_pasajero(1, 1, 1, 1);
    sp_ri17_registrar_pasajero(2, 2, 2, 2);
    sp_ri17_registrar_pasajero(3, 3, 3, 3);
    sp_ri17_registrar_pasajero(4, 4, 4, 4);
    sp_ri17_registrar_pasajero(5, 5, 5, 5);
    sp_ri17_registrar_pasajero(6, 6, 6, 6);
    sp_ri17_registrar_pasajero(7, 7, 7, 7);
    sp_ri17_registrar_pasajero(8, 8, 8, 8);
    sp_ri17_registrar_pasajero(9, 9, 9, 9);
    sp_ri17_registrar_pasajero(10, 10, 10, 10);
    commit;
end;
/

-- 23. VALORACION_VIAJES (10 registros - sin sequence)
insert into valoracion_viajes (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) values (1, 1, 1, 8, 8, 9);
insert into valoracion_viajes (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) values (2, 2, 2, 1, 1, 8);
insert into valoracion_viajes (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) values (2, 2, 2, 10, 10, 10);
insert into valoracion_viajes (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) values (3, 3, 3, 10, 10, 9);
insert into valoracion_viajes (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) values (4, 4, 4, 8, 8, 8);
insert into valoracion_viajes (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) values (5, 5, 5, 4, 4, 10);
insert into valoracion_viajes (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) values (5, 5, 5, 3, 3, 9);
insert into valoracion_viajes (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) values (6, 6, 6, 5, 5, 10);
insert into valoracion_viajes (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) values (7, 7, 7, 6, 6, 8);
insert into valoracion_viajes (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) values (8, 8, 8, 7, 7, 9);
commit;
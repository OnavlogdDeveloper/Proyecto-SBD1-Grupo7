-- =============================================================================
-- PROYECTO DE BASE DE DATOS (SBD1) - GRUPO 7
-- SCRIPT 02: CARGA DE DATOS EN TABLAS DE ENTRADA (DML - INSERTS)
-- Motor: Oracle Database 21c Express Edition (XE)
-- Descripción: Inserción de lotes de datos de prueba y de negocio usando
--              secuencias (.nextval) en las entidades correspondientes.
-- =============================================================================


-- =============================================================================
-- SECCIÓN 1: ONASSIS TORREALBA
-- =============================================================================

-- 1. AGENCIAS_VIAJES (10 registros - usa seq_agen_viajes.nextval)
INSERT INTO AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
VALUES (seq_agen_viajes.nextval, 'Viajes Mundo Azul', 'www.mundoazul.com', 'Ofrecer experiencias inolvidables en cruceros y playas.');

INSERT INTO AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
VALUES (seq_agen_viajes.nextval, 'Tour Operadora Andina', 'www.andinatours.com', 'Especialistas en aventura y montaña en Sudamérica.');

INSERT INTO AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
VALUES (seq_agen_viajes.nextval, 'Europa Premium Travel', 'www.europapremium.com', 'Viajes de lujo y cultura por el viejo continente.');

INSERT INTO AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
VALUES (seq_agen_viajes.nextval, 'Caribe Total', 'www.caribetotal.com', 'Paquetes todo incluido en el Caribe y Cancún.');

INSERT INTO AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
VALUES (seq_agen_viajes.nextval, 'Asia Express Tours', 'www.asiaexpress.com', 'Descubre Asia con guías certificados y paquetes familiares.');

INSERT INTO AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
VALUES (seq_agen_viajes.nextval, 'Safari & Africa', 'www.safariyafrica.com', 'Safaris fotográficos y turismo de aventura en África.');

INSERT INTO AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
VALUES (seq_agen_viajes.nextval, 'Oceanía Adventures', 'www.oceaniaadv.com', 'Explora Australia, Nueva Zelanda y el Pacífico.');

INSERT INTO AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
VALUES (seq_agen_viajes.nextval, 'USA & Canada Tours', 'www.usacanadatours.com', 'Rutas por Norteamérica, ciudades y parques nacionales.');

INSERT INTO AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
VALUES (seq_agen_viajes.nextval, 'Romance & Spa Getaways', 'www.romancespa.com', 'Escapadas románticas y bienestar para parejas.');

INSERT INTO AGENCIAS_VIAJES (id, nombre, pagina_web, mision_descripcion)
VALUES (seq_agen_viajes.nextval, 'GastroTravel Gourmet', 'www.gastrotravel.com', 'Turismo gastronómico y rutas del vino por el mundo.');
COMMIT;

-- 2. PROVEEDORES (10 registros - usa seq_provedores.nextval)
INSERT INTO PROVEEDORES (id_empresa, rif, nombre, tipo) VALUES (seq_provedores.nextval, 12345678, 'Avianca', 'LINEAS_AEREAS');
INSERT INTO PROVEEDORES (id_empresa, rif, nombre, tipo) VALUES (seq_provedores.nextval, 23456789, 'Carnival Cruise Line', 'CRUCEROS');
INSERT INTO PROVEEDORES (id_empresa, rif, nombre, tipo) VALUES (seq_provedores.nextval, 34567890, 'Hertz Rent a Car', 'ALQUILER_DE_VEHICULO');
INSERT INTO PROVEEDORES (id_empresa, rif, nombre, tipo) VALUES (seq_provedores.nextval, 45678901, 'Marriott Hotels', 'HOTELES');
INSERT INTO PROVEEDORES (id_empresa, rif, nombre, tipo) VALUES (seq_provedores.nextval, 56789012, 'Iberia', 'LINEAS_AEREAS');
INSERT INTO PROVEEDORES (id_empresa, rif, nombre, tipo) VALUES (seq_provedores.nextval, 67890123, 'Royal Caribbean', 'CRUCEROS');
INSERT INTO PROVEEDORES (id_empresa, rif, nombre, tipo) VALUES (seq_provedores.nextval, 78901234, 'Avis', 'ALQUILER_DE_VEHICULO');
INSERT INTO PROVEEDORES (id_empresa, rif, nombre, tipo) VALUES (seq_provedores.nextval, 89012345, 'Hilton', 'HOTELES');
INSERT INTO PROVEEDORES (id_empresa, rif, nombre, tipo) VALUES (seq_provedores.nextval, 90123456, 'LATAM Airlines', 'LINEAS_AEREAS');
INSERT INTO PROVEEDORES (id_empresa, rif, nombre, tipo) VALUES (seq_provedores.nextval, 11223344, 'Norwegian Cruise', 'CRUCEROS');
COMMIT;

-- 3. ASESOR_VIAJES (10 registros - usa seq_asesor_viajes.nextval)
INSERT INTO ASESOR_VIAJES (id, doc_identidad, nombre, apellido) VALUES (seq_asesor_viajes.nextval, 1001, 'Carlos', 'Pérez');
INSERT INTO ASESOR_VIAJES (id, doc_identidad, nombre, apellido) VALUES (seq_asesor_viajes.nextval, 1002, 'María', 'González');
INSERT INTO ASESOR_VIAJES (id, doc_identidad, nombre, apellido) VALUES (seq_asesor_viajes.nextval, 1003, 'José', 'Rodríguez');
INSERT INTO ASESOR_VIAJES (id, doc_identidad, nombre, apellido) VALUES (seq_asesor_viajes.nextval, 1004, 'Ana', 'Martínez');
INSERT INTO ASESOR_VIAJES (id, doc_identidad, nombre, apellido) VALUES (seq_asesor_viajes.nextval, 1005, 'Luis', 'Fernández');
INSERT INTO ASESOR_VIAJES (id, doc_identidad, nombre, apellido) VALUES (seq_asesor_viajes.nextval, 1006, 'Laura', 'López');
INSERT INTO ASESOR_VIAJES (id, doc_identidad, nombre, apellido) VALUES (seq_asesor_viajes.nextval, 1007, 'Pedro', 'Sánchez');
INSERT INTO ASESOR_VIAJES (id, doc_identidad, nombre, apellido) VALUES (seq_asesor_viajes.nextval, 1008, 'Sofía', 'Ramírez');
INSERT INTO ASESOR_VIAJES (id, doc_identidad, nombre, apellido) VALUES (seq_asesor_viajes.nextval, 1009, 'Diego', 'Torres');
INSERT INTO ASESOR_VIAJES (id, doc_identidad, nombre, apellido) VALUES (seq_asesor_viajes.nextval, 1010, 'Valentina', 'Flores');
COMMIT;

-- 4. AREAS_INTERES (10 registros - usa seq_area_interes.nextval)
INSERT INTO AREAS_INTERES (id, nombre, descripcion) VALUES (seq_area_interes.nextval, 'Aventura', 'Deportes extremos, trekking y exploración.');
INSERT INTO AREAS_INTERES (id, nombre, descripcion) VALUES (seq_area_interes.nextval, 'Celebraciones Especiales', 'Lunas de miel, aniversarios y bodas.');
INSERT INTO AREAS_INTERES (id, nombre, descripcion) VALUES (seq_area_interes.nextval, 'Cultura & Educación', 'Museos, historia y tours académicos.');
INSERT INTO AREAS_INTERES (id, nombre, descripcion) VALUES (seq_area_interes.nextval, 'Submarinismo', 'Buceo y snorkel en arrecifes y cuevas.');
INSERT INTO AREAS_INTERES (id, nombre, descripcion) VALUES (seq_area_interes.nextval, 'Pesca', 'Pesca deportiva en ríos y mares.');
INSERT INTO AREAS_INTERES (id, nombre, descripcion) VALUES (seq_area_interes.nextval, 'Gastronomía', 'Rutas del vino, comida local y mercados.');
INSERT INTO AREAS_INTERES (id, nombre, descripcion) VALUES (seq_area_interes.nextval, 'Romance', 'Escapadas para parejas y cenas románticas.');
INSERT INTO AREAS_INTERES (id, nombre, descripcion) VALUES (seq_area_interes.nextval, 'SPA & Bienestar', 'Retiros de yoga, meditación y spa.');
INSERT INTO AREAS_INTERES (id, nombre, descripcion) VALUES (seq_area_interes.nextval, 'Turismo familiar', 'Parques temáticos y cruceros familiares.');
INSERT INTO AREAS_INTERES (id, nombre, descripcion) VALUES (seq_area_interes.nextval, 'Ecoturismo', 'Contacto con la naturaleza y sostenibilidad.');
COMMIT;

-- 5. SOCIOS_NEGOCIO (10 registros - sin sequence)
INSERT INTO SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin) VALUES (DATE '2023-01-01', 2, 1, DATE '2024-01-01');
INSERT INTO SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin) VALUES (DATE '2023-02-01', 3, 1, DATE '2024-02-01');
INSERT INTO SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin) VALUES (DATE '2023-03-01', 4, 2, DATE '2024-03-01');
INSERT INTO SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin) VALUES (DATE '2023-04-01', 5, 3, DATE '2024-04-01');
INSERT INTO SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin) VALUES (DATE '2023-05-01', 6, 4, NULL);
INSERT INTO SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin) VALUES (DATE '2023-06-01', 7, 5, NULL);
INSERT INTO SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin) VALUES (DATE '2023-07-01', 8, 6, NULL);
INSERT INTO SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin) VALUES (DATE '2023-08-01', 9, 7, NULL);
INSERT INTO SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin) VALUES (DATE '2023-09-01', 10, 8, NULL);
INSERT INTO SOCIOS_NEGOCIO (fecha_inicio, id_agencia, id_socio, fecha_fin) VALUES (DATE '2023-10-01', 10, 9, NULL);
COMMIT;

-- 6. AGENCIAS_PROVEEDORES (10 registros - sin sequence)
INSERT INTO AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) VALUES (DATE '2023-01-01', 1, 1, DATE '2024-01-01');
INSERT INTO AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) VALUES (DATE '2023-02-01', 2, 2, DATE '2024-02-01');
INSERT INTO AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) VALUES (DATE '2023-03-01', 3, 3, DATE '2024-03-01');
INSERT INTO AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) VALUES (DATE '2023-04-01', 4, 4, NULL);
INSERT INTO AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) VALUES (DATE '2023-05-01', 5, 5, NULL);
INSERT INTO AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) VALUES (DATE '2023-06-01', 6, 6, NULL);
INSERT INTO AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) VALUES (DATE '2023-07-01', 7, 7, NULL);
INSERT INTO AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) VALUES (DATE '2023-08-01', 8, 8, NULL);
INSERT INTO AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) VALUES (DATE '2023-09-01', 9, 9, NULL);
INSERT INTO AGENCIAS_PROVEEDORES (fecha_inicio, id_agencia_viajes, id_proveedor, fecha_fin) VALUES (DATE '2023-10-01', 10, 10, NULL);
COMMIT;

-- 7. AGENCIAS_ASESORES (10 registros - sin sequence)
INSERT INTO AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) VALUES (DATE '2023-01-01', 1, 1, DATE '2024-01-01');
INSERT INTO AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) VALUES (DATE '2023-02-01', 2, 2, DATE '2024-02-01');
INSERT INTO AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) VALUES (DATE '2023-03-01', 3, 3, DATE '2024-03-01');
INSERT INTO AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) VALUES (DATE '2023-04-01', 4, 4, NULL);
INSERT INTO AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) VALUES (DATE '2023-05-01', 5, 5, NULL);
INSERT INTO AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) VALUES (DATE '2023-06-01', 6, 6, NULL);
INSERT INTO AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) VALUES (DATE '2023-07-01', 7, 7, NULL);
INSERT INTO AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) VALUES (DATE '2023-08-01', 8, 8, NULL);
INSERT INTO AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) VALUES (DATE '2023-09-01', 9, 9, NULL);
INSERT INTO AGENCIAS_ASESORES (fecha_inicio, id_agencia_viajes, id_asesor_viajes, fecha_fin) VALUES (DATE '2023-10-01', 10, 10, NULL);
COMMIT;

-- 8. PAQUETE_TURISTICO (10 registros - usa seq_paq_turist.nextval)
INSERT INTO PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
VALUES (seq_paq_turist.nextval, 1, 'Crucero Caribe 7 días', 'Todo incluido por el Caribe.', 2, 7);

INSERT INTO PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
VALUES (seq_paq_turist.nextval, 2, 'Trekking Machu Picchu', 'Aventura en los Andes.', 4, 5);

INSERT INTO PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
VALUES (seq_paq_turist.nextval, 3, 'París Romántico', 'Ciudad luz para parejas.', 2, 4);

INSERT INTO PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
VALUES (seq_paq_turist.nextval, 4, 'Cancún Todo Incluido', 'Playa y diversión.', 4, 6);

INSERT INTO PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
VALUES (seq_paq_turist.nextval, 5, 'Tokio & Kioto', 'Cultura milenaria.', 3, 8);

INSERT INTO PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
VALUES (seq_paq_turist.nextval, 6, 'Safari Kenia', 'Fauna salvaje.', 2, 6);

INSERT INTO PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
VALUES (seq_paq_turist.nextval, 7, 'Australia & NZ', 'Aventura en Oceanía.', 4, 10);

INSERT INTO PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
VALUES (seq_paq_turist.nextval, 8, 'Ruta 66 USA', 'Parques y ciudades.', 2, 7);

INSERT INTO PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
VALUES (seq_paq_turist.nextval, 9, 'Spa en Bali', 'Relax y bienestar.', 2, 5);

INSERT INTO PAQUETE_TURISTICO (id, id_agencia_viajes, nombre, descripcion, cantidad_personas, duracion_total_dias)
VALUES (seq_paq_turist.nextval, 10, 'Ruta del Vino Toscana', 'Gastronomía y vinos.', 4, 4);
COMMIT;

-- 9. ESPECIALIZACION_DETALLE (10 registros - usa seq_espe_detalle.nextval)
INSERT INTO ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
VALUES (seq_espe_detalle.nextval, 1, 1, 1, 1, 'Enfoque en aventura marina.');

INSERT INTO ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
VALUES (seq_espe_detalle.nextval, 2, 2, 2, 2, 'Luna de miel en montaña.');

INSERT INTO ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
VALUES (seq_espe_detalle.nextval, 3, 3, 3, 3, 'Tour cultural intensivo.');

INSERT INTO ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
VALUES (seq_espe_detalle.nextval, 4, 4, 4, 4, 'Buceo en arrecifes.');

INSERT INTO ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
VALUES (seq_espe_detalle.nextval, 5, 5, 5, 5, 'Pesca en ríos japoneses.');

INSERT INTO ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
VALUES (seq_espe_detalle.nextval, 6, 6, 6, 6, 'Gastronomía local.');

INSERT INTO ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
VALUES (seq_espe_detalle.nextval, 7, 7, 7, 7, 'Romance en alta mar.');

INSERT INTO ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
VALUES (seq_espe_detalle.nextval, 8, 8, 8, 8, 'Retiro de spa.');

INSERT INTO ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
VALUES (seq_espe_detalle.nextval, 9, 9, 9, 9, 'Viaje familiar.');

INSERT INTO ESPECIALIZACION_DETALLE (id, id_especializacion, id_agencia_viajes, id_paquete_turistico, id_asesor_viajes, comentarios)
VALUES (seq_espe_detalle.nextval, 10, 10, 10, 10, 'Ecoturismo.');
COMMIT;

-- 10. CALENDARIO_ANUAL (10 registros - sin sequence)
INSERT INTO CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) VALUES (DATE '2024-01-15', 1, 1, 'Salida enero.');
INSERT INTO CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) VALUES (DATE '2024-02-20', 2, 2, 'Salida febrero.');
INSERT INTO CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) VALUES (DATE '2024-03-10', 3, 3, 'Salida marzo.');
INSERT INTO CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) VALUES (DATE '2024-04-05', 4, 4, 'Salida abril.');
INSERT INTO CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) VALUES (DATE '2024-05-12', 5, 5, 'Salida mayo.');
INSERT INTO CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) VALUES (DATE '2026-12-18', 6, 6, 'Salida temporada alta diciembre.');
INSERT INTO CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) VALUES (DATE '2027-01-22', 7, 7, 'Salida verano austral.');
INSERT INTO CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) VALUES (DATE '2027-02-28', 8, 8, 'Salida febrero ruta 66.');
INSERT INTO CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) VALUES (DATE '2027-03-14', 9, 9, 'Salida marzo bienestar.');
INSERT INTO CALENDARIO_ANUAL (fecha_salida, id_paq_turist, id_agencia_viajes, descripcion) VALUES (DATE '2027-04-25', 10, 10, 'Salida primavera toscana.');
COMMIT;

-- 11. HIST_PRECIOS (10 registros - sin sequence)
INSERT INTO HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia) VALUES (DATE '2023-01-01', 1, 1, DATE '2023-12-31', 150.00);
INSERT INTO HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia) VALUES (DATE '2023-01-01', 2, 2, NULL, 200.00);
INSERT INTO HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia) VALUES (DATE '2023-01-01', 3, 3, DATE '2023-12-31', 180.00);
INSERT INTO HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia) VALUES (DATE '2023-01-01', 4, 4, NULL, 220.00);
INSERT INTO HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia) VALUES (DATE '2023-01-01', 5, 5, DATE '2023-12-31', 250.00);
INSERT INTO HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia) VALUES (DATE '2023-01-01', 6, 6, NULL, 300.00);
INSERT INTO HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia) VALUES (DATE '2023-01-01', 7, 7, DATE '2023-12-31', 280.00);
INSERT INTO HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia) VALUES (DATE '2023-01-01', 8, 8, NULL, 190.00);
INSERT INTO HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia) VALUES (DATE '2023-01-01', 9, 9, DATE '2023-12-31', 210.00);
INSERT INTO HIST_PRECIOS (fecha_inicio, id_paq_turist, id_agencia_viajes, fecha_fin, cost_base_dia) VALUES (DATE '2023-01-01', 10, 10, NULL, 260.00);
COMMIT;

-- 12. DET_SERVICIOS (10 registros - usa seq_det_servicios.nextval)
INSERT INTO DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
VALUES (seq_det_servicios.nextval, 1, 1, 'BOLETOS', 'S', 'Vuelo ida y vuelta.');

INSERT INTO DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
VALUES (seq_det_servicios.nextval, 2, 2, 'ALOJAMIENTO', 'N', 'Hotel 4 estrellas.');

INSERT INTO DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
VALUES (seq_det_servicios.nextval, 3, 3, 'ALQ_CARROS', 'N', 'Auto compacto.');

INSERT INTO DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
VALUES (seq_det_servicios.nextval, 4, 4, 'BOLETOS', 'S', 'Tren panorámico.');

INSERT INTO DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
VALUES (seq_det_servicios.nextval, 5, 5, 'ALOJAMIENTO', 'S', 'Ryokan tradicional.');

INSERT INTO DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
VALUES (seq_det_servicios.nextval, 6, 6, 'ALQ_CARROS', 'N', '4x4 safari.');

INSERT INTO DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
VALUES (seq_det_servicios.nextval, 7, 7, 'BOLETOS', 'S', 'Vuelo interno.');

INSERT INTO DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
VALUES (seq_det_servicios.nextval, 8, 8, 'ALOJAMIENTO', 'N', 'Motel ruta.');

INSERT INTO DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
VALUES (seq_det_servicios.nextval, 9, 9, 'ALQ_CARROS', 'N', 'Auto de lujo.');

INSERT INTO DET_SERVICIOS (id, id_paq_turist, id_agencia_viajes, tipo_servicio, comida, descripcion)
VALUES (seq_det_servicios.nextval, 10, 10, 'BOLETOS', 'S', 'Catamarán.');
COMMIT;


-- =============================================================================
-- SECCIÓN 2: CRISTIAN TERÁN
-- =============================================================================

-- 13. PAISES (10 registros - usa seq_paises.nextval)
INSERT INTO PAISES (id, nombre, region_tour, nacionalidad, continente) VALUES (seq_paises.nextval, 'Venezuela', 'MCSA', 'Venezolano', 'AM');
INSERT INTO PAISES (id, nombre, region_tour, nacionalidad, continente) VALUES (seq_paises.nextval, 'España', 'EUR', 'Español', 'EU');
INSERT INTO PAISES (id, nombre, region_tour, nacionalidad, continente) VALUES (seq_paises.nextval, 'Italia', 'EUR', 'Italiano', 'EU');
INSERT INTO PAISES (id, nombre, region_tour, nacionalidad, continente) VALUES (seq_paises.nextval, 'Japón', 'AS', 'Japonés', 'AS');
INSERT INTO PAISES (id, nombre, region_tour, nacionalidad, continente) VALUES (seq_paises.nextval, 'Kenia', 'AMO', 'Keniano', 'AF');
INSERT INTO PAISES (id, nombre, region_tour, nacionalidad, continente) VALUES (seq_paises.nextval, 'Australia', 'ANZP', 'Australiano', 'OC');
INSERT INTO PAISES (id, nombre, region_tour, nacionalidad, continente) VALUES (seq_paises.nextval, 'Estados Unidos', 'USACC', 'Estadounidense', 'AM');
INSERT INTO PAISES (id, nombre, region_tour, nacionalidad, continente) VALUES (seq_paises.nextval, 'México', 'MCSA', 'Mexicano', 'AM');
INSERT INTO PAISES (id, nombre, region_tour, nacionalidad, continente) VALUES (seq_paises.nextval, 'Egipto', 'AMO', 'Egipcio', 'AF');
INSERT INTO PAISES (id, nombre, region_tour, nacionalidad, continente) VALUES (seq_paises.nextval, 'Francia', 'EUR', 'Francés', 'EU');
COMMIT;

-- 14. CLIENTES (10 registros - ajustado a doc_identidad_rif y seq_clientes.nextval)
INSERT INTO CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido) VALUES (seq_clientes.nextval, 'Juan', 12345678, 'NATURAL', 'Pérez', 'Gómez');
INSERT INTO CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido) VALUES (seq_clientes.nextval, 'María', 23456789, 'NATURAL', 'González', 'Ruiz');
INSERT INTO CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido) VALUES (seq_clientes.nextval, 'Pedro', 34567890, 'NATURAL', 'Rodríguez', 'López');
INSERT INTO CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido) VALUES (seq_clientes.nextval, 'Ana', 45678901, 'NATURAL', 'Martínez', 'Fernández');
INSERT INTO CLIENTES (id_general, nombre, doc_identidad_rif, tipo, primer_apellido, segundo_apellido) VALUES (seq_clientes.nextval, 'Luis', 56789012, 'NATURAL', 'Fernández', 'Sánchez');
INSERT INTO CLIENTES (id_general, nombre, doc_identidad_rif, tipo) VALUES (seq_clientes.nextval, 'Inversiones El Ávila Express, C.A.', 78901234, 'JURIDICO');
INSERT INTO CLIENTES (id_general, nombre, doc_identidad_rif, tipo) VALUES (seq_clientes.nextval, 'Repuestos y Servicios Los Chaguaramos, S.R.L.', 89012345, 'JURIDICO');
INSERT INTO CLIENTES (id_general, nombre, doc_identidad_rif, tipo) VALUES (seq_clientes.nextval, 'TecnoSoluciones Caracas, F.P.', 90123456, 'JURIDICO');
INSERT INTO CLIENTES (id_general, nombre, doc_identidad_rif, tipo) VALUES (seq_clientes.nextval, 'Panadería y Pastelería La Castellana, C.A.', 67890123, 'JURIDICO');
INSERT INTO CLIENTES (id_general, nombre, doc_identidad_rif, tipo) VALUES (seq_clientes.nextval, 'Asociación Civil Vecinos del Parque', 11223344, 'JURIDICO');
COMMIT;

-- 15. VIAJEROS (10 registros - usa seq_viajeros.nextval)
INSERT INTO VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) VALUES (seq_viajeros.nextval, 'Carlos', 'Pérez', 'Gómez', 'M', DATE '1980-01-01', 'Andrés');
INSERT INTO VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) VALUES (seq_viajeros.nextval, 'María', 'González', 'Ruiz', 'F', DATE '1985-05-15', 'Isabel');
INSERT INTO VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) VALUES (seq_viajeros.nextval, 'Pedro', 'Rodríguez', 'López', 'M', DATE '1990-08-20', NULL);
INSERT INTO VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) VALUES (seq_viajeros.nextval, 'Ana', 'Martínez', 'Fernández', 'F', DATE '1992-11-30', 'Lucía');
INSERT INTO VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) VALUES (seq_viajeros.nextval, 'Luis', 'Fernández', 'Sánchez', 'M', DATE '1975-03-10', NULL);
INSERT INTO VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) VALUES (seq_viajeros.nextval, 'Laura', 'López', 'Ramírez', 'F', DATE '1988-07-04', 'Beatriz');
INSERT INTO VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) VALUES (seq_viajeros.nextval, 'Pedro', 'Sánchez', 'Torres', 'M', DATE '1995-12-12', 'José');
INSERT INTO VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) VALUES (seq_viajeros.nextval, 'Sofía', 'Ramírez', 'Flores', 'F', DATE '2000-02-25', NULL);
INSERT INTO VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) VALUES (seq_viajeros.nextval, 'Diego', 'Torres', 'Pérez', 'M', DATE '1982-09-18', 'Alberto');
INSERT INTO VIAJEROS (id_general, primer_nombre, primer_apellido, segundo_apellido, genero, fecha_nacimiento, segundo_nombre) VALUES (seq_viajeros.nextval, 'Valentina', 'Flores', 'Gómez', 'F', DATE '1998-06-08', 'Camila');
COMMIT;

-- 16. CIUDADES (10 registros - usa seq_ciudades.nextval)
INSERT INTO CIUDADES (id, id_pais, nombre, descrip_turist) VALUES (seq_ciudades.nextval, 1, 'Caracas', 'Capital de Venezuela, vibrante y cultural.');
INSERT INTO CIUDADES (id, id_pais, nombre, descrip_turist) VALUES (seq_ciudades.nextval, 2, 'Madrid', 'Capital de España, museos y tapas.');
INSERT INTO CIUDADES (id, id_pais, nombre, descrip_turist) VALUES (seq_ciudades.nextval, 3, 'Roma', 'La ciudad eterna, historia y pasta.');
INSERT INTO CIUDADES (id, id_pais, nombre, descrip_turist) VALUES (seq_ciudades.nextval, 4, 'Tokio', 'Metrópolis moderna y tradición milenaria.');
INSERT INTO CIUDADES (id, id_pais, nombre, descrip_turist) VALUES (seq_ciudades.nextval, 5, 'Nairobi', 'Puerta de entrada a los safaris.');
INSERT INTO CIUDADES (id, id_pais, nombre, descrip_turist) VALUES (seq_ciudades.nextval, 6, 'Sídney', 'Ópera, playas y vida urbana.');
INSERT INTO CIUDADES (id, id_pais, nombre, descrip_turist) VALUES (seq_ciudades.nextval, 7, 'Nueva York', 'La ciudad que nunca duerme.');
INSERT INTO CIUDADES (id, id_pais, nombre, descrip_turist) VALUES (seq_ciudades.nextval, 8, 'Cancún', 'Playas de arena blanca y arrecifes.');
INSERT INTO CIUDADES (id, id_pais, nombre, descrip_turist) VALUES (seq_ciudades.nextval, 9, 'El Cairo', 'Pirámides y legado faraónico.');
INSERT INTO CIUDADES (id, id_pais, nombre, descrip_turist) VALUES (seq_ciudades.nextval, 10, 'París', 'La ciudad de la luz y el amor.');
COMMIT;

-- 17. PASAPORTES (10 registros - sin sequence)
INSERT INTO PASAPORTES (id_viajero, id_pais, numero) VALUES (1, 1, 10000001);
INSERT INTO PASAPORTES (id_viajero, id_pais, numero) VALUES (2, 2, 10000002);
INSERT INTO PASAPORTES (id_viajero, id_pais, numero) VALUES (3, 3, 10000003);
INSERT INTO PASAPORTES (id_viajero, id_pais, numero) VALUES (4, 4, 10000004);
INSERT INTO PASAPORTES (id_viajero, id_pais, numero) VALUES (5, 5, 10000005);
INSERT INTO PASAPORTES (id_viajero, id_pais, numero) VALUES (6, 6, 10000006);
INSERT INTO PASAPORTES (id_viajero, id_pais, numero) VALUES (7, 7, 10000007);
INSERT INTO PASAPORTES (id_viajero, id_pais, numero) VALUES (8, 8, 10000008);
INSERT INTO PASAPORTES (id_viajero, id_pais, numero) VALUES (9, 9, 10000009);
INSERT INTO PASAPORTES (id_viajero, id_pais, numero) VALUES (10, 10, 10000010);
COMMIT;


-- =============================================================================
-- SECCIÓN 3: CRISTIAN TERÁN
-- =============================================================================

-- 18. ITINERARIOS (10 registros - sin sequence)
INSERT INTO ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias) VALUES (1, 1, 8, 8, 1, 7);
INSERT INTO ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias) VALUES (2, 2, 1, 1, 1, 3);
INSERT INTO ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias) VALUES (2, 2, 10, 10, 2, 2);
INSERT INTO ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias) VALUES (3, 3, 10, 10, 1, 4);
INSERT INTO ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias) VALUES (4, 4, 8, 8, 1, 6);
INSERT INTO ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias) VALUES (5, 5, 4, 4, 1, 5);
INSERT INTO ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias) VALUES (5, 5, 3, 3, 2, 3);
INSERT INTO ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias) VALUES (6, 6, 5, 5, 1, 6);
INSERT INTO ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias) VALUES (7, 7, 6, 6, 1, 10);
INSERT INTO ITINERARIOS (id_paq_turist, id_agen_viajes, id_ciudad, id_pais, secuencia, estadia_dias) VALUES (8, 8, 7, 7, 1, 7);
INSERT INTO ITINERARIOS (ID_PAQ_TURIST, ID_AGEN_VIAJES, ID_CIUDAD, ID_PAIS, SECUENCIA, ESTADIA_DIAS) VALUES (9, 9, 1, 1, 1, 10);
INSERT INTO ITINERARIOS (ID_PAQ_TURIST, ID_AGEN_VIAJES, ID_CIUDAD, ID_PAIS, SECUENCIA, ESTADIA_DIAS) VALUES (10, 10, 8, 8, 1, 7);
COMMIT;

-- 19. REG_AGENCIAS (10 registros)
INSERT INTO REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) VALUES (1, 1, DATE '2023-01-10', 11);
INSERT INTO REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) VALUES (2, 2, DATE '2023-02-15', 12);
INSERT INTO REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) VALUES (3, 3, DATE '2023-03-20', 13);
INSERT INTO REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) VALUES (4, 4, DATE '2023-04-25', 14);
INSERT INTO REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) VALUES (5, 5, DATE '2023-05-30', 15);
INSERT INTO REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) VALUES (6, 6, DATE '2023-06-05', 16);
INSERT INTO REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) VALUES (7, 7, DATE '2023-07-10', 17);
INSERT INTO REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) VALUES (8, 8, DATE '2023-08-15', 18);
INSERT INTO REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) VALUES (9, 9, DATE '2023-09-20', 19);
INSERT INTO REG_AGENCIAS (id_agen_viajes, id_cliente, fecha_registro, nro_cliente) VALUES (10, 10, DATE '2023-10-25', 20);
COMMIT;

-- 20. REG_PASAJEROS (10 registros)
INSERT INTO REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) VALUES (1, 1, DATE '2023-01-15', 21);
INSERT INTO REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) VALUES (2, 2, DATE '2023-02-20', 22);
INSERT INTO REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) VALUES (3, 3, DATE '2023-03-25', 23);
INSERT INTO REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) VALUES (4, 4, DATE '2023-04-30', 24);
INSERT INTO REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) VALUES (5, 5, DATE '2023-05-05', 25);
INSERT INTO REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) VALUES (6, 6, DATE '2023-06-10', 26);
INSERT INTO REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) VALUES (7, 7, DATE '2023-07-15', 27);
INSERT INTO REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) VALUES (8, 8, DATE '2023-08-20', 28);
INSERT INTO REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) VALUES (9, 9, DATE '2023-09-25', 29);
INSERT INTO REG_PASAJEROS (id_agen_viaje, id_viajero, fecha_registro, nro_viajero) VALUES (10, 10, DATE '2023-10-30', 30);
COMMIT;

-- 21. PAQUETE_CONTRATOS (10 registros - incluye fecha_emision y seq_paq_contrato.nextval)
INSERT INTO PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
VALUES (seq_paq_contrato.nextval, 1, 1, DATE '2023-11-01', DATE '2023-11-01', 1500.00, 51, 11, 1, DATE '2024-01-15');

INSERT INTO PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
VALUES (seq_paq_contrato.nextval, 2, 2, DATE '2023-11-02', DATE '2023-11-02', 2000.00, 52, 12, 2, DATE '2024-02-20');

INSERT INTO PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
VALUES (seq_paq_contrato.nextval, 3, 3, DATE '2023-11-03', DATE '2023-11-03', 1800.00, 53, 13, 3, DATE '2024-03-10');

INSERT INTO PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
VALUES (seq_paq_contrato.nextval, 4, 4, DATE '2023-11-04', DATE '2023-11-04', 2200.00, 54, 14, 4, DATE '2024-04-05');

INSERT INTO PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
VALUES (seq_paq_contrato.nextval, 5, 5, DATE '2023-11-05', DATE '2023-11-05', 2500.00, 55, 15, 5, DATE '2024-05-12');

INSERT INTO PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
VALUES (seq_paq_contrato.nextval, 6, 6, DATE '2023-11-06', DATE '2023-11-06', 3000.00, 56, 16, 6, DATE '2026-12-18');

INSERT INTO PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
VALUES (seq_paq_contrato.nextval, 7, 7, DATE '2023-11-07', DATE '2023-11-07', 2800.00, 57, 17, 7, DATE '2027-01-22');

INSERT INTO PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
VALUES (seq_paq_contrato.nextval, 8, 8, DATE '2023-11-08', DATE '2023-11-08', 1900.00, 58, 18, 8, DATE '2027-02-28');

INSERT INTO PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
VALUES (seq_paq_contrato.nextval, 9, 9, DATE '2023-11-09', DATE '2023-11-09', 2100.00, 59, 19, 9, DATE '2027-03-14');

INSERT INTO PAQUETE_CONTRATOS (nro_presupuesto, id_paq_turist, id_agencia_viajes, fecha_aprob, fecha_emision, cost_total, nro_factura, nro_reg_client, id_asesor, fecha_salida)
VALUES (seq_paq_contrato.nextval, 10, 10, DATE '2023-11-10', DATE '2023-11-10', 2600.00, 60, 20, 10, DATE '2027-04-25');
COMMIT;

-- 22. DET_PASAJEROS (10 registros - sin sequence)
INSERT INTO DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje) VALUES (1, 1, 1, 1);
INSERT INTO DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje) VALUES (2, 2, 2, 2);
INSERT INTO DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje) VALUES (3, 3, 3, 3);
INSERT INTO DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje) VALUES (4, 4, 4, 4);
INSERT INTO DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje) VALUES (5, 5, 5, 5);
INSERT INTO DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje) VALUES (6, 6, 6, 6);
INSERT INTO DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje) VALUES (7, 7, 7, 7);
INSERT INTO DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje) VALUES (8, 8, 8, 8);
INSERT INTO DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje) VALUES (9, 9, 9, 9);
INSERT INTO DET_PASAJEROS (id_vjro, id_pqte_contr, id_pqte_turist, id_agen_vje) VALUES (10, 10, 10, 10);
COMMIT;

-- 23. VALORACION_VIAJES (10 registros - sin sequence)
INSERT INTO VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) VALUES (1, 1, 1, 8, 8, 9);
INSERT INTO VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) VALUES (2, 2, 2, 1, 1, 8);
INSERT INTO VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) VALUES (2, 2, 2, 10, 10, 10);
INSERT INTO VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) VALUES (3, 3, 3, 10, 10, 9);
INSERT INTO VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) VALUES (4, 4, 4, 8, 8, 8);
INSERT INTO VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) VALUES (5, 5, 5, 4, 4, 10);
INSERT INTO VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) VALUES (5, 5, 5, 3, 3, 9);
INSERT INTO VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) VALUES (6, 6, 6, 5, 5, 10);
INSERT INTO VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) VALUES (7, 7, 7, 6, 6, 8);
INSERT INTO VALORACION_VIAJES (id_paq_cont, id_paq_turistico, id_agencia_vjes, id_ciudad, id_pais, valor) VALUES (8, 8, 8, 7, 7, 9);
COMMIT;


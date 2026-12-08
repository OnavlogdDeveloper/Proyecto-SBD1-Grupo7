# Reportes Parametrizados (Jaspersoft Studio 9.0.3) — Grupo 7

Carpeta del repositorio destinada al control de versiones del código fuente **`.jrxml`** y plantilla de estilos **`.jrtx`** de los **13 reportes parametrizados** del caso de estudio **Viajes y Turismo**, conectados a **Oracle Database 21c Express Edition (XE)** (`XEPDB1`).

> **Nota de versionamiento:** El archivo `.gitignore` excluye los compilados binarios (`*.jasper`). Para ejecutar o previsualizar los reportes, abrir los `.jrxml` en **Jaspersoft Studio Professional 9.0.3** con el Data Adapter **`Oracle SBD1 Grupo 7 (XEPDB1)`** y el controlador `ojdbc11.jar`.

---

## 1. Plantilla Maestra y Archivos Base (`../plantilla/`)

| Archivo | Propósito |
| :--- | :--- |
| [`plantilla_grupo7.jrtx`](../plantilla/plantilla_grupo7.jrtx) | Paleta oficial unificada (`#1A343D`, `#305F72`, `#6399A5`, `#AFD1D8`, `#91948C`, `#EEF6F8`) y tipografía `DejaVu Sans` para PDF. |
| [`base_portrait_grupo7.jrxml`](../plantilla/base_portrait_grupo7.jrxml) | Plantilla base Carta Vertical (`612 × 792 px`, márgenes `36 px`) con banner, barra de filtros, pie de página y banda `No Data`. |
| [`base_landscape_grupo7.jrxml`](../plantilla/base_landscape_grupo7.jrxml) | Plantilla base Carta Horizontal (`792 × 612 px`, márgenes `36 px`) con banner, barra de filtros, pie de página y banda `No Data`. |

Todos los reportes `R-01` al `R-13` referencian `"../plantilla/plantilla_grupo7.jrtx"` y consultan directamente las vistas `VW_*` definidas en `scripts/01_ddl_estructura.sql`.

---

## 2. Inventario de Reportes (R-01 al R-13)

Todos los reportes utilizan **parámetros significativos orientados a los usuarios/clientes** (sin IDs internos) y separan automáticamente en páginas independientes cualquier coincidencia múltiple u homónimo.

### Parte I — Reportes R-01 al R-07

| Código | Archivo `.jrxml` | Orientación | Reglas / Aspectos Clave |
| :--- | :--- | :--- | :--- |
| **R-01** | [`R-01_presupuesto_contrato.jrxml`](./R-01_presupuesto_contrato.jrxml) | Vertical | Conversión USD/EUR vía `fn_ri02_convertir_usd_eur` (RI-02), fechas acumuladas y manifiesto de viajeros. |
| **R-02** | [`R-02_expediente_viajero.jrxml`](./R-02_expediente_viajero.jrxml) | Vertical | Apoyado en `idx_detpas_vjro`, pasaportes/registros con `LISTAGG` y badges `PRÓXIMO`/`EN CURSO`/`CONCLUIDO`. |
| **R-03** | [`R-03_historial_cliente.jrxml`](./R-03_historial_cliente.jrxml) | Horizontal | 10 columnas, badge `NATURAL`/`JURIDICO`, `LEFT JOIN ASESOR_VIAJES` y Total General por cliente. |
| **R-04** | [`R-04_historial_socios.jrxml`](./R-04_historial_socios.jrxml) | Vertical | Proyección reflexiva **RI-10** (`id_agencia` o `id_socio`) agrupada por vigencia `ACTIVO`/`HISTÓRICO`. |
| **R-05** | [`R-05_historial_asesores.jrxml`](./R-05_historial_asesores.jrxml) | Horizontal | Apoyado en `idx_agases_ag_as`, `LISTAGG(DISTINCT)` de especializaciones y conteo sin duplicación de contratos. |
| **R-06** | [`R-06_historial_proveedores.jrxml`](./R-06_historial_proveedores.jrxml) | Vertical | Agrupación decodificada por categoría **RI-06** (`Líneas Aéreas`, `Cruceros`, `Alquiler de Vehículos`, `Hoteles`). |
| **R-07** | [`R-07_catalogo_paquetes_vigentes.jrxml`](./R-07_catalogo_paquetes_vigentes.jrxml) | Horizontal | Tarjetas comerciales con tarifa activa, salidas del año en curso, ranking **RI-18** (`DESC NULLS LAST`) y `fn_ri02_convertir_usd_eur`. |

### Parte II — Reportes R-08 al R-13

| Código | Archivo `.jrxml` | Orientación | Reglas / Aspectos Clave |
| :--- | :--- | :--- | :--- |
| **R-08** | [`R-08_ficha_paquete.jrxml`](./R-08_ficha_paquete.jrxml) | Vertical | Ficha pre-venta sobre `VW_ITINERARIO_DETALLADO`, sub-tablas de servicios/salidas y conversión EUR vía `fn_ri02_convertir_usd_eur`. |
| **R-09** | [`R-09_calendario_salidas.jrxml`](./R-09_calendario_salidas.jrxml) | Horizontal | Salidas vigentes del año en curso (`>= SYSDATE`), filtro de mes en texto/número y badges de ocupación. |
| **R-10** | [`R-10_areas_influencia.jrxml`](./R-10_areas_influencia.jrxml) | Vertical | Jerarquía escalonada de 4 niveles (Especialización → País → Ciudad → Paquetes) con 3 `Group Headers` anidados. |
| **R-11** | [`R-11_historico_costos_desempeno.jrxml`](./R-11_historico_costos_desempeno.jrxml) | Horizontal | Histórico de tarifas (`VIGENTE`/`CERRADA`), desempeño de contratos y 2 gráficos JFreeChart con paleta oficial. |
| **R-12** | [`R-12_ranking_valoraciones.jrxml`](./R-12_ranking_valoraciones.jrxml) | Horizontal | Ranking **RI-18** (`DESC NULLS LAST` sin imputar ceros) + gráfico de barras horizontales Top Destinos (escala 0–10). |
| **R-13** | [`R-13_viajes_pendientes_valoracion.jrxml`](./R-13_viajes_pendientes_valoracion.jrxml) | Horizontal | Seguimiento operativo ventana de 15 días (`NOT EXISTS` en `VALORACION_VIAJES`) con prioridades `ALTA` y `MEDIA`. |

---

## 3. Documentación Relacionada

- **Guía de Formato, Estilo y Diseño de Reportes (v1.0.0):** [Abrir en Google Docs](https://docs.google.com/document/d/1G06nQE0qgsv15qUa8xHHse_5I061dISk_hgTVKwqfKE/edit)
- **Guía de Casos de Prueba para Defensa de Reportes R-01 al R-13 (v2.0.0 — 39 casos verificados):** [Abrir en Google Docs](https://docs.google.com/document/d/1-s5mWGlMwJNX64PCuro6p-2CIGH6lWhgifWqXoxM59c/edit)

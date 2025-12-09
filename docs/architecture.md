# Arquitectura de plataforma NSR LATAM

Este repositorio despliega la base de la plataforma NSR para toda LATAM:

- Grupo de recursos por entorno (`rg-nsr-latam-platform-<env>`).
- Log Analytics + Application Insights.
- Entorno de Azure Container Apps.
- Azure API Management.
- Azure Static Web Apps (frontend NSR LATAM).
- Container Apps para:
  - orchestrator
  - text2sql
  - forecasting
  - rag
- Recursos de datos:
  - workspace de Fabric LATAM (`fab-nsr-latam-<env>`).
  - Lakehouse NSR LATAM en OneLake (`lh-nsr-latam-<env>`).
  - Azure AI Search.
  - Storage para documentos de negocio (si aplica).

El Lakehouse es unico para LATAM; la segmentacion por pais se hace por columnas
(`country`, `market`, etc.) y por estructura de carpetas en OneLake.

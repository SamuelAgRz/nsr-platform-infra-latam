# nsr-platform-infra-latam

Infraestructura base para la plataforma NSR LATAM en Azure.

Este repositorio define, usando Bicep:

- Recursos compartidos por entorno (dev / qa / prod)
- Entorno de Azure Container Apps
- Azure API Management
- Azure Static Web Apps para el frontend
- Container Apps para los agentes (orchestrator, text2sql, forecasting, rag)
- Recursos de datos en Fabric / OneLake (workspace LATAM + Lakehouse LATAM)
- Observabilidad (Log Analytics + Application Insights)
- Azure AI Search y almacenamiento de documentos de negocio (si aplica)

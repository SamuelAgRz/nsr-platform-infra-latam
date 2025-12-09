// Esqueleto de definicion de workspace de Fabric para LATAM.
// Ajusta el tipo de recurso segun disponibilidad en tu tenant.

param projectName string
param environment string
param location string

// Placeholder: aqui solo estandarizamos el nombre.
var workspaceName = 'fab-${projectName}-${environment}'

output workspaceName string = workspaceName

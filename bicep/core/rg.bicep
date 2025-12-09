@description('Nombre base del proyecto')
param projectName string

@description('Entorno: dev, qa, prod')
param environment string

@description('Region de despliegue')
param location string

// Este modulo no crea el grupo de recursos, solo estandariza el nombre.
// En despliegues reales lo haras a nivel de suscripcion, o crearas el RG fuera.
var resourceGroupName = 'rg-${projectName}-platform-${environment}'

output resourceGroupName string = resourceGroupName

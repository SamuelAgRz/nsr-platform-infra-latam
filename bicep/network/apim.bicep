param location string
param apimName string

resource apim 'Microsoft.ApiManagement/service@2021-08-01' = {
  name: apimName
  location: location
  sku: {
    name: 'Consumption'
    capacity: 0
  }
  properties: {
    publisherEmail: 'nsr-admin@example.com'
    publisherName: 'NSR LATAM Platform'
  }
}

// outputs minimos para que otros modulos puedan usar el gateway si lo necesitan
output gatewayUrl string = apim.properties.gatewayUrl

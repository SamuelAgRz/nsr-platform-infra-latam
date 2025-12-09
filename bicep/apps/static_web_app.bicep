param location string
param staticWebAppName string

// Solo define el recurso base; la configuracion de build se hace en el pipeline
resource swa 'Microsoft.Web/staticSites@2022-03-01' = {
  name: staticWebAppName
  location: location
  sku: {
    name: 'Standard'
    tier: 'Standard'
  }
  properties: {
    repositoryToken: 'GITHUB_TOKEN_PLACEHOLDER'
    buildProperties: {
      appLocation: '/'
      apiLocation: ''
      outputLocation: 'build'
    }
  }
}

output defaultHostname string = swa.properties.defaultHostname

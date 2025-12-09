param location string
param workspaceName string

resource logAnalytics 'Microsoft.OperationalInsights/workspaces@2022-10-01' = {
  name: workspaceName
  location: location
  properties: {
    retentionInDays: 30
    sku: {
      name: 'PerGB2018'
    }
  }
}

output workspaceId string = logAnalytics.properties.customerId
// En escenarios reales, la sharedKey se obtiene via salida de ARM, aqui solo placeholder:
output sharedKey string = 'REEMPLAZAR_CON_KEY_O_USAR_LIST_KEYS_EN_PIPELINE'

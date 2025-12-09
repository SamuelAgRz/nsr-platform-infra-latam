@description('Nombre del entorno: dev, qa, prod')
param environment string

@description('Region de despliegue')
param location string = 'brazilsouth'

@description('Nombre base del proyecto')
param projectName string = 'nsr-latam'

/* CORE */
module rg 'core/rg.bicep' = {
  name: 'rg-${projectName}-${environment}'
  params: {
    projectName: projectName
    environment: environment
    location: location
  }
}

module logAnalytics 'core/log_analytics.bicep' = {
  name: 'la-${projectName}-${environment}'
  params: {
    location: location
    workspaceName: 'law-${projectName}-${environment}'
  }
}

module appInsights 'core/app_insights.bicep' = {
  name: 'appi-${projectName}-${environment}'
  params: {
    location: location
    appInsightsName: 'appi-${projectName}-${environment}'
    logAnalyticsId: logAnalytics.outputs.workspaceId
  }
}

/* CONTAINER APPS ENV + APIM */
module containerEnv 'network/containerapps_env.bicep' = {
  name: 'cae-${projectName}-${environment}'
  params: {
    location: location
    environmentName: 'cae-${projectName}-${environment}'
    logAnalyticsCustomerId: logAnalytics.outputs.workspaceId
    logAnalyticsSharedKey: logAnalytics.outputs.sharedKey
  }
}

module apim 'network/apim.bicep' = {
  name: 'apim-${projectName}-${environment}'
  params: {
    location: location
    apimName: 'apim-${projectName}-${environment}'
  }
}

/* STATIC WEB APP */
module staticWebApp 'apps/static_web_app.bicep' = {
  name: 'swa-${projectName}-${environment}'
  params: {
    location: location
    staticWebAppName: 'swa-${projectName}-frontend-${environment}'
  }
}

/* CONTAINER APPS PARA AGENTES */
module orchestrator 'apps/container_orchestrator.bicep' = {
  name: 'ca-orchestrator-${projectName}-${environment}'
  params: {
    location: location
    containerEnvName: containerEnv.outputs.environmentName
    appName: 'ca-${projectName}-orchestrator-${environment}'
    appInsightsConnectionString: appInsights.outputs.connectionString
  }
}

module text2sql 'apps/container_text2sql.bicep' = {
  name: 'ca-text2sql-${projectName}-${environment}'
  params: {
    location: location
    containerEnvName: containerEnv.outputs.environmentName
    appName: 'ca-${projectName}-text2sql-${environment}'
    appInsightsConnectionString: appInsights.outputs.connectionString
  }
}

module forecasting 'apps/container_forecasting.bicep' = {
  name: 'ca-forecasting-${projectName}-${environment}'
  params: {
    location: location
    containerEnvName: containerEnv.outputs.environmentName
    appName: 'ca-${projectName}-forecasting-${environment}'
    appInsightsConnectionString: appInsights.outputs.connectionString
  }
}

module rag 'apps/container_rag.bicep' = {
  name: 'ca-rag-${projectName}-${environment}'
  params: {
    location: location
    containerEnvName: containerEnv.outputs.environmentName
    appName: 'ca-${projectName}-rag-${environment}'
    appInsightsConnectionString: appInsights.outputs.connectionString
  }
}

/* DATA (Fabric / OneLake / AI Search / Docs) */
module fabricWorkspace 'data/fabric_workspace.bicep' = {
  name: 'fabric-ws-${projectName}-${environment}'
  params: {
    projectName: projectName
    environment: environment
    location: location
  }
}

module lakehouse 'data/lakehouse.bicep' = {
  name: 'lakehouse-${projectName}-${environment}'
  params: {
    workspaceName: fabricWorkspace.outputs.workspaceName
    lakehouseName: 'lh-${projectName}-${environment}'
  }
}

module aiSearch 'data/ai_search.bicep' = {
  name: 'ai-search-${projectName}-${environment}'
  params: {
    location: location
    searchServiceName: 'search-${projectName}-${environment}'
  }
}

module docsStorage 'data/docs_storage.bicep' = {
  name: 'docs-storage-${projectName}-${environment}'
  params: {
    location: location
    storageAccountName: 'st${replace(projectName, '-', '')}${environment}'
  }
}

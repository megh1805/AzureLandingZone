
targetScope = 'resourceGroup'

@description('Name of the Log Analytics Workspace')
param workspaceName string

@description('Location for the workspace')
param location string

resource logAnalytics 'Microsoft.OperationalInsights/workspaces@2021-06-01' = {
  name: workspaceName
  location: location
  properties: {
    sku: {
      name: 'PerGB2018'
    }
    retentionInDays: 30
  }
}

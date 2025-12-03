
targetScope = 'subscription'

param location string = 'australiaeast'

resource rgMonitor 'Microsoft.Resources/resourceGroups@2021-04-01' = {
  name: 'rg-monitor-nonprod'
  location: location
}

module monitoring 'br:github.com/TL-Consulting-Lab/azure-module-bicep/resources/monitoring.bicep:master' = {
  name: 'monitoringModule'
  scope: resourceGroup(rgMonitor.name)
  params: {
    location: location
    rgName: rgMonitor.name
    workspaceName: toLower('${take('npmon${uniqueString(subscription().id)}', 24)}')
  }
}

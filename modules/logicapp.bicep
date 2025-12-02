
targetScope = 'resourceGroup'

@description('Name of the Logic App')
param logicAppName string

@description('Location for the Logic App')
param location string

resource logicApp 'Microsoft.Logic/workflows@2019-05-01' = {
  name: logicAppName
  location: location
  properties: {
    state: 'Enabled'
  }
}

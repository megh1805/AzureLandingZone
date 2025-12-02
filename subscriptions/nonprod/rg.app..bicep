targetScope = 'subscription'

param location string = 'australiaeast'

resource rgApp 'Microsoft.Resources/resourceGroups@2021-04-01' = {
  name: 'rg-app-nonprod'
  location: location
}

module functionApp '../../modules/functionapp.bicep' = {
  name: 'functionAppModule'
  scope: resourceGroup(rgApp.name)
  params: {
    location: location
    rgName: rgApp.name
    functionAppName: toLower('${take('npfunc${uniqueString(subscription().id)}', 24)}')
  }
}

module logicApp '../../modules/logicapp.bicep' = {
  name: 'logicAppModule'
  scope: resourceGroup(rgApp.name)
  params: {
    location: location
    rgName: rgApp.name
    logicAppName: toLower('${take('nplogic${uniqueString(subscription().id)}', 24)}')
  }
}
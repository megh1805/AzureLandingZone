targetScope = 'subscription'

param location string = 'australiaeast'

resource rgApp 'Microsoft.Resources/resourceGroups@2021-04-01' = {
  name: 'rg-app-nonprod'
  location: location
}

module functionApp 'br:github.com/TL-Consulting-Lab/azure-module-bicep/resources/functionapp.bicep:master' = {
  name: 'functionAppModule'
  scope: resourceGroup(rgApp.name)
  params: {
    location: location
    rgName: rgApp.name
    functionAppName: toLower('${take('npfunc${uniqueString(subscription().id)}', 24)}')
  }
}

module logicApp 'br:github.com/TL-Consulting-Lab/azure-module-bicep/resources/logicapp.bicep:master' = {
  name: 'logicAppModule'
  scope: resourceGroup(rgApp.name)
  params: {
    location: location
    rgName: rgApp.name
    logicAppName: toLower('${take('nplogic${uniqueString(subscription().id)}', 24)}')
  }
}
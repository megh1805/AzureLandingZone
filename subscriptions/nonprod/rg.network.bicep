
targetScope = 'subscription'

param location string = 'australiaeast'

resource rgNetwork 'Microsoft.Resources/resourceGroups@2021-04-01' = {
  name: 'rg-network-nonprod'
  location: location
}

module vnet 'br:github.com/TL-Consulting-Lab/azure-module-bicep/resources/vnet.bicep:master' = {
  name: 'vnetModule'
  scope: resourceGroup(rgNetwork.name)
  params: {
    location: location
    rgName: rgNetwork.name
    vnetName: toLower('${take('npvnet${uniqueString(subscription().id)}', 24)}')
    addressPrefix: '10.10.0.0/16'
  }
}

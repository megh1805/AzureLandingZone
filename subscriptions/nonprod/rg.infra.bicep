targetScope = 'subscription'

@description('Location for the resource group')
param location string = 'australiaeast'

@description('Hardcoded subscription ID')
var subscriptionId = '/subscriptions/5c6cb20f-4150-4a7c-bbb3-960871618c91' // Replace with actual subscription ID


resource rgInfra 'Microsoft.Resources/resourceGroups@2021-04-01' = {
  name: 'rg-infra-nonprod'
  location: location
}

module storage 'br:github.com/TL-Consulting-Lab/azure-module-bicep/resources/storage.bicep:master' = {
  name: 'storageModule'
  scope: resourceGroup(rgInfra.name) // ✅ FIX
  params: {
    location: location
    rgName: rgInfra.name
    storageName: toLower('${take('npstor${uniqueString(subscription().id)}', 24)}')
  }
}

module keyVaultModule 'br:github.com/TL-Consulting-Lab/azure-module-bicep/resources/keyvault.bicep:master' = {
  name: 'keyVaultModule'
  scope: resourceGroup(rgInfra.name) // ✅ FIX
  params: {
    location: location
    rgName: rgInfra.name
    kvName: toLower('${take('npkv${uniqueString(subscription().id)}', 24)}')
  }
}

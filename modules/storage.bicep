
targetScope = 'resourceGroup'

@description('Name of the Storage Account')
param storageName string

@description('Location for the Storage Account')
param location string

@description('Resource Group Name')
param rgName string

resource storage 'Microsoft.Storage/storageAccounts@2021-09-01' = {
  name: storageName
  location: location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  properties: {
    accessTier: 'Hot'
  }
}

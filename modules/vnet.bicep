
targetScope = 'resourceGroup'

@description('Name of the Virtual Network')
param vnetName string

@description('Location for the VNet')
param location string

@description('Address prefix for the VNet')
param addressPrefix string

resource vnet 'Microsoft.Network/virtualNetworks@2022-07-01' = {
  name: vnetName
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        addressPrefix
      ]
    }
    subnets: [
      {
        name: 'default'
        properties: {
          addressPrefix: '10.10.1.0/24'
        }
      }
    ]
  }
}


targetScope = 'resourceGroup'

@description('Name of the Key Vault')
param kvName string

@description('Location for the Key Vault')
param location string

@description('Resource Group Name')
param rgName string

resource keyVault 'Microsoft.KeyVault/vaults@2022-07-01' = {
  name: kvName
  location: location
  properties: {
    sku: {
      family: 'A'
      name: 'standard'
    }
    tenantId: subscription().tenantId
    accessPolicies: [] // Add policies later if needed
    enabledForDeployment: true
    enabledForTemplateDeployment: true
    enabledForDiskEncryption: true
  }
}

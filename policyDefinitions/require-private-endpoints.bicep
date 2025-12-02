targetScope = 'tenant'
resource requirePrivateEndpointPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: 'require-private-endpoints'
  properties: {
    displayName: 'Require Private Endpoints for KV/Storage'
    description: 'Ensure private endpoints are configured for Key Vault and Storage.'
    policyType: 'Custom'
    mode: 'Indexed'
    policyRule: {
      if: {
        anyOf: [
          {
            field: 'type'
            equals: 'Microsoft.KeyVault/vaults'
          }
          {
            field: 'type'
            equals: 'Microsoft.Storage/storageAccounts'
          }
        ]
      }
      then: {
        effect: 'auditIfNotExists'
        details: {
          type: 'Microsoft.Network/privateEndpoints'
        }
      }
    }
  }
}

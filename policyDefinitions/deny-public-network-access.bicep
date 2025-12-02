targetScope = 'tenant'
resource denyPublicAccessPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: 'deny-public-network-access'
  properties: {
    displayName: 'Deny Public Network Access'
    description: 'Prevent public network access for services.'
    policyType: 'Custom'
    mode: 'Indexed'
    policyRule: {
      if: {
        field: 'Microsoft.KeyVault/vaults/publicNetworkAccess'
        equals: 'Enabled'
      }
      then: {
        effect: 'deny'
      }
    }
  }
}

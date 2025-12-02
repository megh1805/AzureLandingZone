targetScope = 'tenant'
resource requireManagedIdentityPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: 'require-managed-identities'
  properties: {
    displayName: 'Require Managed Identities'
    description: 'Ensure managed identities are enabled where supported.'
    policyType: 'Custom'
    mode: 'Indexed'
    policyRule: {
      if: {
        field: 'identity.type'
        notEquals: 'SystemAssigned'
      }
      then: {
        effect: 'deny'
      }
    }
  }
}

targetScope = 'managementGroup'

param mgName string = 'mg-ampcontrol-nonprod'

resource denyAnonStorageAssignment 'Microsoft.Authorization/policyAssignments@2021-06-01' = {
  name: 'assign-deny-anon-storage'
  scope: managementGroup(mgName)
  properties: {
    displayName: 'Deny Anonymous Storage Access'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', 'deny-anonymous-storage')
    enforcementMode: 'Default'
  }
}

resource requirePrivateEndpointAssignment 'Microsoft.Authorization/policyAssignments@2021-06-01' = {
  name: 'assign-require-private-endpoints'
  scope: managementGroup(mgName)
  properties: {
    displayName: 'Require Private Endpoints for KV/Storage'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', 'require-private-endpoints')
    enforcementMode: 'Default'
  }
}

resource requireManagedIdentityAssignment 'Microsoft.Authorization/policyAssignments@2021-06-01' = {
  name: 'assign-require-managed-identities'
  scope: managementGroup(mgName)
  properties: {
    displayName: 'Require Managed Identities'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', 'require-managed-identities')
    enforcementMode: 'Default'
  }
}


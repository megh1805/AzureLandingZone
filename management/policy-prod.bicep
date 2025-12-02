
targetScope = 'managementGroup'

param mgName string = 'mg-ampcontrol-prod'

resource denyPublicAccessAssignment 'Microsoft.Authorization/policyAssignments@2021-06-01' = {
  name: 'assign-deny-public-access'
  scope: managementGroup(mgName)
  properties: {
    displayName: 'Deny Public Network Access'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', 'deny-public-network-access')
    enforcementMode: 'Default'
  }
}

resource requireVnetIntegrationAssignment 'Microsoft.Authorization/policyAssignments@2021-06-01' = {
  name: 'assign-require-vnet-integration'
  scope: managementGroup(mgName)
  properties: {
    displayName: 'Require VNET Integration for Runtimes'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', 'require-vnet-integration')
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

resource requireDiagnosticLogsAssignment 'Microsoft.Authorization/policyAssignments@2021-06-01' = {
  name: 'assign-require-diagnostic-logs'
  scope: managementGroup(mgName)
  properties: {
    displayName: 'Require Diagnostic Logs'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', 'require-diagnostic-logs')
    enforcementMode: 'Default'
  }
}

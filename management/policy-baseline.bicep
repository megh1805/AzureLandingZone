
targetScope = 'managementGroup'

param mgName string = 'mg-ampcontrol-root'

targetScope = 'managementGroup'

param mgName string = 'mg-ampcontrol-root'

resource allowedRegionsAssignment 'Microsoft.Authorization/policyAssignments@2021-06-01' = {
  name: 'assign-allowed-regions'
  scope: managementGroup(mgName)
  properties: {
    displayName: 'Allowed Regions Assignment'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', 'enforce-allowed-regions')
    parameters: {
      allowedLocations: {
        value: [
          'australiaeast'
          'australiasoutheast'
        ]
      }
    }
    enforcementMode: 'Default'
  }
}

resource requiredTagsAssignment 'Microsoft.Authorization/policyAssignments@2021-06-01' = {
  name: 'assign-required-tags'
  scope: managementGroup(mgName)
  properties: {
    displayName: 'Required Tags Assignment'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', 'enforce-required-tags')
    parameters: {
      tagName: {
        value: 'Environment'
      }
    }
    enforcementMode: 'Default'
  }
}

resource enforceHttpsAssignment 'Microsoft.Authorization/policyAssignments@2021-06-01' = {
  name: 'assign-enforce-https'
  scope: managementGroup(mgName)
  properties: {
    displayName: 'Enforce HTTPS/TLS Assignment'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', 'enforce-https-tls')
    enforcementMode: 'Default'
  }
}

resource enforceDiagnosticsAssignment 'Microsoft.Authorization/policyAssignments@2021-06-01' = {
  name: 'assign-enforce-diagnostics'
  scope: managementGroup(mgName)
  properties: {
    displayName: 'Enforce Diagnostic Settings Assignment'
    policyDefinitionId: tenantResourceId('Microsoft.Authorization/policyDefinitions', 'enforce-diagnostics-settings')
    enforcementMode: 'Default'
  }

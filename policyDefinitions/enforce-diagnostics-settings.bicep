targetScope = 'tenant'
resource enforceDiagnosticsPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: 'enforce-diagnostics-settings'
  properties: {
    displayName: 'Enforce Diagnostic Settings'
    description: 'Ensure diagnostic settings are enabled.'
    policyType: 'Custom'
    mode: 'Indexed'
    policyRule: {
      if: {
        field: 'Microsoft.Insights/diagnosticSettings'
        exists: false
      }
      then: {
        effect: 'audit'
      }
    }
  }
}

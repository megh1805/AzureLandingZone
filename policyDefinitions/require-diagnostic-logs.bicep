targetScope = 'tenant'
resource requireDiagnosticLogsPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: 'require-diagnostic-logs'
  properties: {
    displayName: 'Require Diagnostic Logs'
    description: 'Ensure diagnostic logs are enabled for resources.'
    policyType: 'Custom'
    mode: 'Indexed'
    policyRule: {
      if: {
        field: 'Microsoft.Insights/diagnosticSettings'
        exists: false
      }
      then: {
        effect: 'deny'
      }
    }
  }
}

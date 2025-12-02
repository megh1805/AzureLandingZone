targetScope = 'tenant'
resource requireVnetIntegrationPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: 'require-vnet-integration'
  properties: {
    displayName: 'Require VNET Integration for Runtimes'
    description: 'Ensure runtimes are integrated with VNET.'
    policyType: 'Custom'
    mode: 'Indexed'
    policyRule: {
      if: {
        field: 'Microsoft.Web/sites/vnetRouteAllEnabled'
        equals: false
      }
      then: {
        effect: 'deny'
      }
    }
  }
}

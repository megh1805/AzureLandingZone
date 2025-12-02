targetScope = 'tenant'
resource allowedRegionsPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: 'enforce-allowed-regions'
  properties: {
    displayName: 'Enforce Allowed Regions'
    description: 'Restrict resource deployment to allowed regions.'
    policyType: 'Custom'
    mode: 'All'
    parameters: {
      allowedLocations: {
        type: 'Array'
        metadata: {
          displayName: 'Allowed Locations'
        }
      }
    }
    policyRule: {
      if: {
        field: 'location'
        notIn: '[parameters(''allowedLocations'')]'
      }
      then: {
        effect: 'deny'
      }
    }
  }
}

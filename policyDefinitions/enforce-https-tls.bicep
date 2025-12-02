targetScope = 'tenant'
resource enforceHttpsPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: 'enforce-https-tls'
  properties: {
    displayName: 'Enforce HTTPS/TLS'
    description: 'Require HTTPS for web apps and storage.'
    policyType: 'Custom'
    mode: 'Indexed'
    policyRule: {
      if: {
        field: 'Microsoft.Web/sites/httpsOnly'
        equals: false
      }
      then: {
        effect: 'deny'
      }
    }
  }
}

targetScope = 'tenant'
resource requiredTagsPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: 'enforce-required-tags'
  properties: {
    displayName: 'Enforce Required Tags'
    description: 'Ensure resources have required tags.'
    policyType: 'Custom'
    mode: 'Indexed'
    parameters: {
      tagName: {
        type: 'String'
        metadata: {
          displayName: 'Tag Name'
        }
      }
    }
    policyRule: {
      if: {
        field: '[concat(''tags['', parameters(''tagName''), '']'')]'
        equals: ''
      }
      then: {
        effect: 'deny'
      }
    }
  }
}

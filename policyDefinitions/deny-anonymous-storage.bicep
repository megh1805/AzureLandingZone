targetScope = 'tenant'
resource denyAnonStoragePolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: 'deny-anonymous-storage'
  properties: {
    displayName: 'Deny Anonymous Access to Storage'
    description: 'Prevent anonymous access to storage accounts.'
    policyType: 'Custom'
    mode: 'Indexed'
    policyRule: {
      if: {
        field: 'Microsoft.Storage/storageAccounts/allowBlobPublicAccess'
        equals: true
      }
      then: {
        effect: 'deny'
      }
    }
  }
}

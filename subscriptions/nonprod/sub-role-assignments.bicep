
targetScope = 'subscription'

@description('Object ID for non-prod owners group')
param nonProdOwnersId string
@description('Object ID for non-prod contributors group')
param nonProdContributorsId string
@description('Object ID for prod owners group')
param prodOwnersId string

resource nonProdOwner 'Microsoft.Authorization/roleAssignments@2020-04-01-preview' = {
  name: guid(subscription().id, nonProdOwnersId, 'Owner')
  properties: {
    principalId: nonProdOwnersId
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '8e3af657-a8ff-443c-a75c-2fe8c4bcb635') // Owner
  }
}

resource nonProdContributor 'Microsoft.Authorization/roleAssignments@2020-04-01-preview' = {
  name: guid(subscription().id, nonProdContributorsId, 'Contributor')
  properties: {
    principalId: nonProdContributorsId
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', 'b24988ac-6180-42a0-ab88-20f7382dd24c') // Contributor
  }
}

resource prodOwner 'Microsoft.Authorization/roleAssignments@2020-04-01-preview' = {
  name: guid(subscription().id, prodOwnersId, 'Owner')
  properties: {
    principalId: prodOwnersId
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '8e3af657-a8ff-443c-a75c-2fe8c4bcb635') // Owner
  }
}

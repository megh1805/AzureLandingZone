
targetScope = 'tenant'

@description('Object ID for platform admins group')
param platformAdminsId string
@description('Object ID for non-prod ops group')
param nonProdOpsId string
@description('Object ID for prod ops group')
param prodOpsId string

resource rootOwner 'Microsoft.Authorization/roleAssignments@2020-04-01-preview' = {
  name: guid('mg-ampcontrol-root', platformAdminsId, 'Owner')
  scope: managementGroup('mg-ampcontrol-root')
  properties: {
    principalId: platformAdminsId
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '8e3af657-a8ff-443c-a75c-2fe8c4bcb635') // Owner
  }
}

resource nonProdContributor 'Microsoft.Authorization/roleAssignments@2020-04-01-preview' = {
  name: guid('mg-ampcontrol-nonprod', nonProdOpsId, 'Contributor')
  scope: managementGroup('mg-ampcontrol-nonprod')
  properties: {
    principalId: nonProdOpsId
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', 'b24988ac-6180-42a0-ab88-20f7382dd24c') // Contributor
  }
}

resource prodContributor 'Microsoft.Authorization/roleAssignments@2020-04-01-preview' = {
  name: guid('mg-ampcontrol-prod', prodOpsId, 'Contributor')
  scope: managementGroup('mg-ampcontrol-prod')
  properties: {
    principalId: prodOpsId
    roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', 'b24988ac-6180-42a0-ab88-20f7382dd24c') // Contributor
  }
}

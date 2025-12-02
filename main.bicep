targetScope = 'subscription'

param location string = 'australiaeast'

// ---------------------------------------------------------
// MANAGEMENT GROUP DEPLOYMENTS (TENANT SCOPE)
// ---------------------------------------------------------

module mg './management/mg.bicep' = {
  name: 'mgDeployment'
  scope: tenant()   // Mg creation must run at tenant
}

// If mg-role-assignments.bicep assigns roles at MG level,
// it must also run at tenant scope
module mgRoles './management/mg-role-assignments.bicep' = {
  name: 'mgRolesModule'
  scope: tenant()
}

// Policy baseline typically applies at subscription level
module policyBaseline './management/policy-baseline.bicep' = {
  name: 'policyBaselineModule'
  scope: subscription()   // Subscription-level policies
  params: {
    location: location
  }
}

module policyNonProd './management/policy-nonprod.bicep' = {
  name: 'policyNonProdDeployment'
  scope: subscription()   // Subscription-level policies
  params: {
    location: location
  }
}

// ---------------------------------------------------------
// POLICY DEFINITIONS (SUBSCRIPTION OR TENANT SCOPE)
// ---------------------------------------------------------

module allowedRegions './policyDefinitions/allowed-regions.bicep' = {
  name: 'allowedRegionsPolicy'
  scope: subscription()
}

module denyAnonymousStorage './policyDefinitions/deny-anonymous-storage.bicep' = {
  name: 'denyAnonymousStoragePolicy'
  scope: subscription()
}

module denyPublicNetworkAccess './policyDefinitions/deny-public-network-access.bicep' = {
  name: 'denyPublicNetworkAccessPolicy'
  scope: subscription()
}

module enforceDiagnostics './policyDefinitions/enforce-diagnostics-settings.bicep' = {
  name: 'enforceDiagnosticsPolicy'
  scope: subscription()
}

module enforceHttps './policyDefinitions/enforce-https-tls.bicep' = {
  name: 'enforceHttpsPolicy'
  scope: subscription()
}

module requireDiagLogs './policyDefinitions/require-diagnostic-logs.bicep' = {
  name: 'requireDiagLogsPolicy'
  scope: subscription()
}

module requireManagedIdentities './policyDefinitions/require-managed-identities.bicep' = {
  name: 'requireManagedIdentitiesPolicy'
  scope: subscription()
}

module requirePrivateEndpoints './policyDefinitions/require-private-endpoints.bicep' = {
  name: 'requirePrivateEndpointsPolicy'
  scope: subscription()
}

module requireVnetIntegration './policyDefinitions/require-vnet-integration.bicep' = {
  name: 'requireVnetIntegrationPolicy'
  scope: subscription()
}

module requiredTags './policyDefinitions/required-tags.bicep' = {
  name: 'requiredTagsPolicy'
  scope: subscription()
}

// ---------------------------------------------------------
// POLICY ASSIGNMENTS (SUBSCRIPTION SCOPE)
// ---------------------------------------------------------

module policyBaseline './management/policy-baseline.bicep' = {
  name: 'policyBaselineModule'
  scope: subscription()
  params: {
    location: location
  }
}

module policyNonProd './management/policy-nonprod.bicep' = {
  name: 'policyNonProdDeployment'
  scope: subscription()
  params: {
    location: location
  }
}

// ---------------------------------------------------------
// NON-PROD RESOURCE GROUPS (SUBSCRIPTION SCOPE)
// ---------------------------------------------------------

module nonProdApp './subscriptions/nonprod/rg-app.bicep' = {
  name: 'nonProdAppRG'
  scope: subscription()   // Deploy RG in current subscription
  params: {
    location: location
  }
}

module nonProdInfra './subscriptions/nonprod/rg-infra.bicep' = {
  name: 'nonProdInfraRG'
  scope: subscription()
  params: {
    location: location
  }
}

module nonProdInfra './subscriptions/nonprod/rg-monitor.bicep' = {
  name: 'nonProdMonitorRG'
  scope: subscription()
  params: {
    location: location
  }
}

module nonProdInfra './subscriptions/nonprod/rg-network.bicep' = {
  name: 'nonProdNetworkRG'
  scope: subscription()
  params: {
    location: location
  }
}


module subRoles './subscriptions/nonprod/sub-role-assignments.bicep' = {
  name: 'subRoleAssignments'
  scope: subscription()
  params: {
    nonProdOwnersId: '<objectId>'
    nonProdContributorsId: '<objectId>'
    prodOwnersId: '<objectId>'
  }
}


// ---------------------------------------------------------
// PROD RESOURCE GROUPS (UNCOMMENT IF NEEDED)
// ---------------------------------------------------------

// module prodApp './subscriptions/prod/rg-app.bicep' = {
//   name: 'prodAppRG'
//   scope: subscription()
//   params: {
//     location: location
//   }
// }

// module prodInfra './subscriptions/prod/rg-infra.bicep' = {
//   name: 'prodInfraRG'
//   scope: subscription()
//   params: {
//     location: location
//   }
// }

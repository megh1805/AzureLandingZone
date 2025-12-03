targetScope = 'subscription'

param location string = 'australiaeast'

// ---------------------------------------------------------
// MANAGEMENT GROUP DEPLOYMENTS (TENANT SCOPE)
// ---------------------------------------------------------

module mg 'br:github.com/TL-Consulting-Lab/azure-module-bicep/management/mg.bicep:master' = {
  name: 'mgDeployment'
  scope: tenant()   // Mg creation must run at tenant
}

// If mg-role-assignments.bicep assigns roles at MG level,
// it must also run at tenant scope
module mgRoles 'br:github.com/TL-Consulting-Lab/azure-module-bicep/management/mg-role-assignments.bicep:master' = {
  name: 'mgRolesModule'
  scope: tenant()
}

// Policy baseline typically applies at subscription level
module policyBaseline 'br:github.com/TL-Consulting-Lab/azure-module-bicep/management/policy-baseline.bicep:master' = {
  name: 'policyBaselineModule'
  scope: subscription()   // Subscription-level policies
  params: {
    location: location
  }
}

module policyNonProd 'br:github.com/TL-Consulting-Lab/azure-module-bicep/management/policy-nonprod.bicep:master' = {
  name: 'policyNonProdDeployment'
  scope: subscription()   // Subscription-level policies
  params: {
    location: location
  }
}

// ---------------------------------------------------------
// POLICY DEFINITIONS (SUBSCRIPTION OR TENANT SCOPE)
// ---------------------------------------------------------

module allowedRegions 'br:github.com/TL-Consulting-Lab/azure-module-bicep/policyDefinitions/allowed-regions.bicep:master' = {
  name: 'allowedRegionsPolicy'
  scope: subscription()
}

module denyAnonymousStorage 'br:github.com/TL-Consulting-Lab/azure-module-bicep/policyDefinitions/deny-anonymous-storage.bicep:master' = {
  name: 'denyAnonymousStoragePolicy'
  scope: subscription()
}

module denyPublicNetworkAccess 'br:github.com/TL-Consulting-Lab/azure-module-bicep/policyDefinitions/deny-public-network-access.bicep:master' = {
  name: 'denyPublicNetworkAccessPolicy'
  scope: subscription()
}

module enforceDiagnostics 'br:github.com/TL-Consulting-Lab/azure-module-bicep/policyDefinitions/enforce-diagnostics-settings.bicep:master' = {
  name: 'enforceDiagnosticsPolicy'
  scope: subscription()
}

module enforceHttps 'br:github.com/TL-Consulting-Lab/azure-module-bicep/policyDefinitions/enforce-https-tls.bicep:master' = {
  name: 'enforceHttpsPolicy'
  scope: subscription()
}

module requireDiagLogs 'br:github.com/TL-Consulting-Lab/azure-module-bicep/policyDefinitions/require-diagnostic-logs.bicep:master' = {
  name: 'requireDiagLogsPolicy'
  scope: subscription()
}

module requireManagedIdentities 'br:github.com/TL-Consulting-Lab/azure-module-bicep/policyDefinitions/require-managed-identities.bicep:master' = {
  name: 'requireManagedIdentitiesPolicy'
  scope: subscription()
}

module requirePrivateEndpoints 'br:github.com/TL-Consulting-Lab/azure-module-bicep/policyDefinitions/require-private-endpoints.bicep:master' = {
  name: 'requirePrivateEndpointsPolicy'
  scope: subscription()
}

module requireVnetIntegration 'br:github.com/TL-Consulting-Lab/azure-module-bicep/policyDefinitions/require-vnet-integration.bicep:master' = {
  name: 'requireVnetIntegrationPolicy'
  scope: subscription()
}

module requiredTags 'br:github.com/TL-Consulting-Lab/azure-module-bicep/policyDefinitions/required-tags.bicep:master' = {
  name: 'requiredTagsPolicy'
  scope: subscription()
}

// ---------------------------------------------------------
// POLICY ASSIGNMENTS (SUBSCRIPTION SCOPE)
// ---------------------------------------------------------

module policyBaseline 'br:github.com/TL-Consulting-Lab/azure-module-bicep/management/policy-baseline.bicep:master' = {
  name: 'policyBaselineModule'
  scope: subscription()
  params: {
    location: location
  }
}

module policyNonProd 'br:github.com/TL-Consulting-Lab/azure-module-bicep/management/policy-nonprod.bicep:master' = {
  name: 'policyNonProdDeployment'
  scope: subscription()
  params: {
    location: location
  }
}

// ---------------------------------------------------------
// NON-PROD RESOURCE GROUPS (SUBSCRIPTION SCOPE)
// ---------------------------------------------------------

module nonProdApp 'br:github.com/TL-Consulting-Lab/azure-module-bicep/subscriptions/nonprod/rg-app.bicep:master' = {
  name: 'nonProdAppRG'
  scope: subscription()   // Deploy RG in current subscription
  params: {
    location: location
  }
}

module nonProdInfra 'br:github.com/TL-Consulting-Lab/azure-module-bicep/subscriptions/nonprod/rg-infra.bicep:master' = {
  name: 'nonProdInfraRG'
  scope: subscription()
  params: {
    location: location
  }
}

module nonProdInfra 'br:github.com/TL-Consulting-Lab/azure-module-bicep/subscriptions/nonprod/rg-monitor.bicep:master' = {
  name: 'nonProdMonitorRG'
  scope: subscription()
  params: {
    location: location
  }
}

module nonProdInfra 'br:github.com/TL-Consulting-Lab/azure-module-bicep/subscriptions/nonprod/rg-network.bicep:master' = {
  name: 'nonProdNetworkRG'
  scope: subscription()
  params: {
    location: location
  }
}


module subRoles 'br:github.com/TL-Consulting-Lab/azure-module-bicep/subscriptions/nonprod/sub-role-assignments.bicep:master' = {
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

// module prodApp 'br:github.com/TL-Consulting-Lab/azure-module-bicep/subscriptions/prod/rg-app.bicep:master' = {
//   name: 'prodAppRG'
//   scope: subscription()
//   params: {
//     location: location
//   }
// }

// module prodInfra 'br:github.com/TL-Consulting-Lab/azure-module-bicep/subscriptions/prod/rg-infra.bicep:master' = {
//   name: 'prodInfraRG'
//   scope: subscription()
//   params: {
//     location: location
//   }
// }

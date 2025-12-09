targetScope = 'subscription'

param location string = 'australiaeast'

---------------------------------------------------------
MANAGEMENT GROUP DEPLOYMENTS (TENANT SCOPE)
---------------------------------------------------------

// Policy baseline typically applies at subscription level-subscription created at this point?
module policyBaseline '../azure-module-bicep/management/policy-baseline.bicep:master' = {
  name: 'policyBaselineModule'
  scope: subscription()   Subscription-level policies
  params: {
    location: location
  }
}

module policyNonProd '../azure-module-bicep/management/policy-nonprod.bicep:master' = {
  name: 'policyNonProdDeployment'
  scope: subscription()   Subscription-level policies
  params: {
    location: location
  }
}

---------------------------------------------------------
POLICY DEFINITIONS (SUBSCRIPTION OR TENANT SCOPE)
---------------------------------------------------------

module allowedRegions '../azure-module-bicep/policyDefinitions/allowed-regions.bicep:master' = {
  name: 'allowedRegionsPolicy'
  scope: subscription()
}

module denyAnonymousStorage '../azure-module-bicep/policyDefinitions/deny-anonymous-storage.bicep:master' = {
  name: 'denyAnonymousStoragePolicy'
  scope: subscription()
}

module denyPublicNetworkAccess '../azure-module-bicep/policyDefinitions/deny-public-network-access.bicep:master' = {
  name: 'denyPublicNetworkAccessPolicy'
  scope: subscription()
}

module enforceDiagnostics '../azure-module-bicep/policyDefinitions/enforce-diagnostics-settings.bicep:master' = {
  name: 'enforceDiagnosticsPolicy'
  scope: subscription()
}

module enforceHttps '../azure-module-bicep/policyDefinitions/enforce-https-tls.bicep:master' = {
  name: 'enforceHttpsPolicy'
  scope: subscription()
}

module requireDiagLogs '../azure-module-bicep/policyDefinitions/require-diagnostic-logs.bicep:master' = {
  name: 'requireDiagLogsPolicy'
  scope: subscription()
}

module requireManagedIdentities '../azure-module-bicep/policyDefinitions/require-managed-identities.bicep:master' = {
  name: 'requireManagedIdentitiesPolicy'
  scope: subscription()
}

module requirePrivateEndpoints '../azure-module-bicep/policyDefinitions/require-private-endpoints.bicep:master' = {
  name: 'requirePrivateEndpointsPolicy'
  scope: subscription()
}

module requireVnetIntegration '../azure-module-bicep/policyDefinitions/require-vnet-integration.bicep:master' = {
  name: 'requireVnetIntegrationPolicy'
  scope: subscription()
}

module requiredTags '../azure-module-bicep/policyDefinitions/required-tags.bicep:master' = {
  name: 'requiredTagsPolicy'
  scope: subscription()
}


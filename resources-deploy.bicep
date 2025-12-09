targetScope = 'subscription'

param location string = 'australiaeast'


---------------------------------------------------------
NON-PROD RESOURCE GROUPS (SUBSCRIPTION SCOPE)
---------------------------------------------------------
module subRoles '../azure-module-bicep/subscriptions/nonprod/sub-role-assignments.bicep:master' = {
  name: 'subRoleAssignments'
  scope: subscription()
  params: {
    nonProdOwnersId: '<objectId>'
    nonProdContributorsId: '<objectId>'
    prodOwnersId: '<objectId>'
  }
}

module nonProdApp '../azure-module-bicep/subscriptions/nonprod/rg-app.bicep:master' = {
  name: 'nonProdAppRG'
  scope: subscription()   Deploy RG in current subscription
  params: {
    location: location
  }
}

module nonProdInfra '../azure-module-bicep/subscriptions/nonprod/rg-infra.bicep:master' = {
  name: 'nonProdInfraRG'
  scope: subscription()
  params: {
    location: location
  }
}

module nonProdInfra '../azure-module-bicep/subscriptions/nonprod/rg-monitor.bicep:master' = {
  name: 'nonProdMonitorRG'
  scope: subscription()
  params: {
    location: location
  }
}

module nonProdInfra '../azure-module-bicep/subscriptions/nonprod/rg-network.bicep:master' = {
  name: 'nonProdNetworkRG'
  scope: subscription()
  params: {
    location: location
  }
}





// ---------------------------------------------------------
// PROD RESOURCE GROUPS (UNCOMMENT IF NEEDED)
// ---------------------------------------------------------

// module prodApp '../azure-module-bicep/subscriptions/prod/rg-app.bicep:master' = {
//   name: 'prodAppRG'
//   scope: subscription()
//   params: {
//     location: location
//   }
// }

// module prodInfra '../azure-module-bicep/subscriptions/prod/rg-infra.bicep:master' = {
//   name: 'prodInfraRG'
//   scope: subscription()
//   params: {
//     location: location
//   }
// }

targetScope = 'subscription'

param location string = 'australiaeast'

---------------------------------------------------------
MANAGEMENT GROUP DEPLOYMENTS (TENANT SCOPE)
---------------------------------------------------------

module mg 'https:github.com/tl-consulting-lab/azure-module-bicep/management/mg.bicep' = {
  name: 'mgDeployment'
  scope: tenant()   Mg creation must run at tenant
}

If mg-role-assignments.bicep assigns roles at MG level,
it must also run at tenant scope
module mgRoles '../azure-module-bicep/management/mg-role-assignments.bicep:master' = {
  name: 'mgRolesModule'
  scope: tenant()
  params: {
    platformAdminsId: '<objectId>'//coem from ali user group creation
    nonProdOpsId: '<objectId>'
    prodOpsId: '<objectId>'
  }
}

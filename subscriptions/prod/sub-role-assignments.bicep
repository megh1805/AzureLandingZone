
targetScope = 'tenant'

@description('Name of the Management Group')
param mgName string = 'mg-ampcontrol-root'

@description('Display name of the Management Group')
param displayName string = 'Root Management Group'

resource mgRoot 'Microsoft.Management/managementGroups@2020-05-01' = {
  name: mgName
  properties: {
    displayName: displayName
  }
}

// resource mgNonProd 'Microsoft.Management/managementGroups@2020-05-01' = {
//   name: 'mg-ampcontrol-nonprod'
//   properties: {
//     displayName: 'Non-Prod'
//     parent: {
//       id: mgRoot.id
//     }
//   }
// }

// resource mgProd 'Microsoft.Management/managementGroups@2020-05-01' = {
//   name: 'mg-ampcontrol-prod'
//   properties: {
//     displayName: 'Prod'
//     parent: {
//       id: mgRoot.id
//     }
//   }
// }

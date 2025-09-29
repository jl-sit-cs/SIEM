targetScope = 'resourceGroup'

param location string
param logAnalyticsWorkspaceName string
param dailyQuota int
param lawName string
param rgName string


var rg = resourceGroup(rgName)



module sentinel 'sentinel.bicep' = {
  name: 'sentinelDeployment'
  scope: rg
  params: {
    rgName: rgName
    location: location
    dailyQuota: dailyQuota
    lawName: lawName
  }
}

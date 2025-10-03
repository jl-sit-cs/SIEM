param location string
param dailyQuota int
param logAnalyticsWorkspaceName string

// 1. Log Analytics Workspace
resource logAnalyticsWorkspace 'Microsoft.OperationalInsights/workspaces@2023-09-01' = {
  name: logAnalyticsWorkspaceName
  location: location
  properties: {
    sku: {
      name: 'PerGB2018'
    }
    retentionInDays: 30
    workspaceCapping: {
      dailyQuotaGb: (dailyQuota == 0) ? null : dailyQuota
    }
  }
}

// 2. Enable Microsoft Sentinel
resource sentinel 'Microsoft.SecurityInsights/onboardingStates@2024-09-01' = {
  name: 'default'
  scope: logAnalyticsWorkspace
}

// 3. Deploy rules as modules
module failedLogin './rules/sentinel.bicep' = {
  name: 'deployFailedLoginRule'
  params: {
    workspaceName: logAnalyticsWorkspaceName

  }
}

module failedNewLogin './rules/newsentinel.bicep' = {
  name: 'deployFailedNewLoginRule'
  params: {
    workspaceName: logAnalyticsWorkspaceName

  }
}

// Output workspace ID
output logAnalyticsWorkspaceId string = logAnalyticsWorkspace.id

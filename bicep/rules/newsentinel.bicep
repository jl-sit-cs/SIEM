

param workspaceName string

resource workspace 'Microsoft.OperationalInsights/workspaces@2023-09-01' existing = {
  name: workspaceName
}

resource failedLoginRule 'Microsoft.SecurityInsights/alertRules@2022-09-01-preview' = {
  name: 'Failed-Logins-Ruless'
  kind: 'Scheduled'
  scope: workspace
  properties: {
    displayName: 'Multiple failed logins detectededed'
    enabled: true
    severity: 'Medium'
    query: '''
      SecurityEvent
      | where EventID == 4625
      | summarize FailedAttempts = count() by Account, bin(TimeGenerated, 5m)
      | where FailedAttempts > 5
    '''
    queryFrequency: 'PT5M'
    queryPeriod: 'PT5M'
    suppressionDuration: 'PT1H'
    suppressionEnabled: false
    triggerOperator: 'GreaterThan'
    triggerThreshold: 0
    tactics: ['CredentialAccess', 'Persistence']
  }
}

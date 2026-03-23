param(
    [Parameter(Mandatory=$true)] $agentId,
    [Parameter(Mandatory=$true)] $status,
    [Parameter(Mandatory=$false)] $message,
    [Parameter(Mandatory=$false)] $task = "Idle",
    [Parameter(Mandatory=$false)] $healthChange = 0
)

$stateFile = "C:\Users\sidek\.openclaw\workspace\public\office-state.json"
$jsFile = "C:\Users\sidek\.openclaw\workspace\public\office-state.js"

if (Test-Path $stateFile) {
    $state = Get-Content $stateFile -Raw | ConvertFrom-Json
    
    foreach ($agent in $state.office.agents) {
        if ($agent.id -eq $agentId) { 
            $agent.status = $status 
            if ($null -ne $task) { $agent.task = $task }
            
            # Update Health
            $agent.health = [Math]::Max(0, [Math]::Min(100, ($agent.health + $healthChange)))
            
            # Record History
            if ($status -eq "idle" -and $null -ne $message) {
                $history = [PSCustomObject]@{
                    time = Get-Date -Format "HH:mm"
                    task = $task
                    result = if ($status -eq "error") { "fail" } else { "success" }
                }
                $agent.history += $history
            }
        }
    }
    
    $state.office.lastUpdate = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ssZ")
    $json = $state | ConvertTo-Json -Depth 5
    $json | Set-Content $stateFile -Encoding UTF8
    "window.XAE_OFFICE_STATE = $json;" | Set-Content $jsFile -Encoding UTF8
}

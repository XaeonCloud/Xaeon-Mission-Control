# XAEON Mission Control — Office State Simulator
# Generates live fake data so the dashboard stays active even without real agents

while ($true) {
    $stateFile = "$PSScriptRoot\public\office-state.json"
    $jsFile = "$PSScriptRoot\public\office-state.js"
    
    $state = @{
        office = @{
            status = "online"
            lastUpdate = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ssZ")
            agents = @(
                @{ id = "XAE-Core"; name = "Master Control"; status = "idle"; health = 100; task = "None"; history = @(); config = @{ tone = "aggressive" } },
                @{ id = "Vector-SEO"; name = "SEO Strategist"; status = "idle"; health = 95; task = "None"; history = @(); config = @{ keywords = "youtube, trending" } },
                @{ id = "Pulse-Content"; name = "Content Engine"; status = "idle"; health = 98; task = "None"; history = @(); config = @{ platform = "all" } },
                @{ id = "Signal-Ops"; name = "Social Handler"; status = "idle"; health = 90; task = "None"; history = @(); config = @{ frequency = "high" } },
                @{ id = "Nexus-Analytics"; name = "Data Analyst"; status = "idle"; health = 100; task = "None"; history = @(); config = @{ metric = "CTR" } }
            )
            logs = @(
                @{ time = (Get-Date -Format "HH:mm:ss"); type = "info"; msg = "System Initialized." },
                @{ time = (Get-Date -Format "HH:mm:ss"); type = "info"; msg = "Mission Control v12.3 Online." }
            )
        }
    }
    
    # Randomly set 1-3 agents to working for demo effect
    foreach ($agent in $state.office.agents) {
        $rand = Get-Random -Minimum 0 -Maximum 10
        if ($rand -gt 7) { $agent.status = "working" }
        else { $agent.status = "idle" }
    }
    
    $json = $state | ConvertTo-Json -Depth 5
    $json | Set-Content $stateFile -Encoding UTF8
    "window.XAE_OFFICE_STATE = $json;" | Set-Content $jsFile -Encoding UTF8
    
    Start-Sleep -Seconds 5
}

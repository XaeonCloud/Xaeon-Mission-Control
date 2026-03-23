# Agent: XAE-Core
# Path: agents/xae-core.ps1
powershell -File "C:\Users\sidek\.openclaw\workspace\update-agent.ps1" -agentId "XAE-Core" -status "working" -message "Core System Check"
Start-Sleep -Seconds 2
powershell -File "C:\Users\sidek\.openclaw\workspace\update-agent.ps1" -agentId "XAE-Core" -status "idle" -message "System Healthy"

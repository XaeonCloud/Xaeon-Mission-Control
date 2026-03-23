# Agent: Pulse-Content
# Path: agents/pulse-content.ps1
powershell -File "C:\Users\sidek\.openclaw\workspace\update-agent.ps1" -agentId "Pulse-Content" -status "working" -message "Content Generation"
Start-Sleep -Seconds 4
powershell -File "C:\Users\sidek\.openclaw\workspace\update-agent.ps1" -agentId "Pulse-Content" -status "idle" -message "Content Published"

# Agent: Signal-Ops
# Path: agents/signal-ops.ps1
powershell -File "C:\Users\sidek\.openclaw\workspace\update-agent.ps1" -agentId "Signal-Ops" -status "working" -message "Broadcasting"
Start-Sleep -Seconds 2
powershell -File "C:\Users\sidek\.openclaw\workspace\update-agent.ps1" -agentId "Signal-Ops" -status "idle" -message "Broadcast Complete"

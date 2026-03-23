# XAEON MISSION CONTROL — Complete Operations Guide
## Version 13.0 — Stable Release

---

## 🚀 QUICK START

### Step 1: Start the Simulation Engine (Generates Live Data)
```powershell
powershell -File "C:\Users\sidek\.openclaw\workspace\simulate-office.ps1"
```
*Keep this terminal window open. This generates the live agent state data.*

---

### Step 2: Start the Controller Bridge (Enables Agent Execution)
In a **new** terminal window:
```powershell
node "C:\Users\sidek\.openclaw\workspace\controller.js"
```
*This bridges commands from the dashboard to your agent scripts.*

---

### Step 3: Open the Dashboard
Double-click this file:
```
C:\Users\sidek\.openclaw\workspace\public\index.html
```
Or paste this into your browser address bar:
```
file:///C:/Users/sidek/.openclaw/workspace/public/index.html
```

---

## 📡 COMMANDS

### CLI Commands (Type in the dashboard CLI bar)
| Command | Action |
|---------|--------|
| `/run XAE-Core` | Launch Master Control Agent |
| `/run Vector-SEO` | Launch SEO Agent |
| `/run Pulse-Content` | Launch Content Agent |
| `/run Signal-Ops` | Launch Social Ops Agent |
| `/run Nexus-Analytics` | Launch Analytics Agent |

### Terminal Commands (Run in PowerShell)
| Command | Purpose |
|---------|---------|
| `powershell -File "C:\Users\sidek\.openclaw\workspace\run-seo.ps1"` | Run SEO agent manually |
| `powershell -File "C:\Users\sidek\.openclaw\workspace\run-content.ps1"` | Run Content agent manually |
| `node "C:\Users\sidek\.openclaw\workspace\controller.js"` | Start the bridge server |
| `powershell -File "C:\Users\sidek\.openclaw\workspace\simulate-office.ps1"` | Start live data simulator |

---

## 🔧 DASHBOARD FEATURES

### Click-to-Run
Click any agent module in the grid to auto-fill the CLI bar with the run command, then press EXEC.

### Status Colors
- **Green glow + blinking avatar** = Agent is Working
- **Yellow border** = Agent is Idle
- **Red flicker** = Error detected

### Registry Panel
Left side shows all 5 agents and their current status in real-time.

### Telemetry Panel
Right side shows CPU and MEM animated bars (cosmetic live jitter).

### System Logs
Bottom-right shows all agent activity with timestamps.

---

## 🛠️ TROUBLESHOOTING

### "OFFLINE" shows on dashboard
1. Make sure `simulate-office.ps1` is running in a terminal
2. Refresh the browser (F5)
3. Check the terminal for errors

### "Launcher Bridge not running" when clicking agents
1. Make sure `node controller.js` is running in a terminal
2. The bridge must be active for agent clicking to work

### Browser freezes or runs out of memory
- Use **v13.0** (Immortal Polling Core) — it has memory leak fixes
- Close other browser tabs consuming RAM
- The dashboard now uses zero-overlap polling (safe indefinitely)

---

## 📁 FILE STRUCTURE

```
C:\Users\sidek\.openclaw\workspace\
├── public/
│   ├── index.html          ← Dashboard (v13.0)
│   └── office-state.json   ← Live state data (auto-generated)
├── agents/
│   ├── xae-core.ps1        ← Master Control Agent
│   ├── vector-seo.ps1      ← SEO Agent
│   ├── pulse-content.ps1    ← Content Agent
│   ├── signal-ops.ps1      ← Social Ops Agent
│   └── nexus-analytics.ps1  ← Analytics Agent
├── controller.js            ← Node.js Bridge Server
├── simulate-office.ps1      ← Live Data Simulator
├── update-agent.ps1         ← State Update Script
├── run-*.ps1               ← Shortcut Launcher Scripts
└── XAEON-Mission-Control/  ← GitHub Repo (Public)
```

---

## 🌐 DEPLOYMENT

### Static Hosting (Netlify / Vercel / GitHub Pages)
Upload `public/index.html` to any static host.

### VPS Deployment
1. Upload the `XAEON-Mission-Control` folder to your VPS
2. Run `node controller.js` with PM2 for background persistence
3. Serve `public/index.html` via Nginx

---

## 🔗 LINKS

- **GitHub Repository:** https://github.com/XaeonCloud/Xaeon-Mission-Control
- **XAEON Cloud:** https://xaeon.cloud

---

## ⚡ PERFORMANCE NOTES

- Dashboard polling: 5-second intervals (prevents memory issues)
- Simulation refresh: 5-second intervals
- No external dependencies required (serverless mode available)
- Compatible with Windows, Linux, Mac (PowerShell/Bash)

---

*Built for the XAEON Cloud ecosystem by DeWayn Blaze.*

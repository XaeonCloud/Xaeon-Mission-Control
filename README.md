# XAEON MISSION CONTROL
### AI Agent Control System — v12.3

A lightweight, cyberpunk-styled AI agent monitoring and control dashboard. Built for developers and power users who want a visual command center for their AI agent workflows.

---

## Features

- **Visual Agent Grid** — Monitor 5 agents simultaneously with pixel-art avatars
- **Real-Time Status** — Instant Working/Idle/Error state updates
- **Live Telemetry** — CPU and Memory tracking with animated bars
- **System Logs** — Centralized log stream with color-coded entries
- **CLI Command Bar** — Execute agent commands directly from the UI
- **Click-to-Run** — Click any agent module to trigger it instantly
- **Health Scoring** — Each agent displays its health percentage
- **Serverless Mode** — Works without a backend (or use the optional Node.js bridge)

---

## Quick Start (Local Machine)

### Option A: Serverless (No Setup Required)
1. Download or clone this repository.
2. Navigate to the `public` folder.
3. Open `index.html` in your browser.
4. Start the simulation to see the dashboard come alive.

### Option B: Full Stack (Recommended)
This gives you real agent execution and live data syncing.

#### Prerequisites
- **Node.js** (v16 or higher)
- **PowerShell** (Windows) or **Bash** (Linux/Mac)
- **PowerShell Execution Policy** set to allow local scripts

#### Setup Steps

**1. Enable Script Execution**
Open PowerShell and run:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**2. Start the Simulation (generates live state data)**
```powershell
powershell -File simulate-office.ps1
```
*(Keep this terminal window open.)*

**3. Start the Controller Bridge (enables agent launching)**
In a new terminal window:
```bash
node controller.js
```

**4. Open the Dashboard**
Double-click `public/index.html` in your file explorer, or navigate to:
```
file:///path/to/XAEON-Mission-Control/public/index.html
```

---

## Project Structure

```
XAEON-Mission-Control/
├── public/
│   ├── index.html          # The dashboard UI
│   ├── office-state.json   # Live state data (auto-generated)
│   └── office-state.js    # JS-accessible state bridge
├── agents/
│   ├── vector-seo.ps1      # SEO Agent
│   ├── pulse-content.ps1   # Content Agent
│   ├── signal-ops.ps1     # Social Ops Agent
│   ├── nexus-analytics.ps1 # Analytics Agent
│   └── xae-core.ps1       # Master Control Agent
├── controller.js           # Node.js API bridge (optional)
├── update-agent.ps1        # State update bridge script
├── simulate-office.ps1     # Live data simulator (for testing)
└── README.md
```

---

## How to Use

### Dashboard Controls
- **Click any agent module** to auto-fill the CLI with the run command
- **Type `/run AgentName`** in the CLI bar and press EXEC
- **Watch the Registry** for real-time status changes

### Available Agents
| Agent | Command | Description |
|-------|---------|-------------|
| XA-CORE | `/run XAE-Core` | Master Control |
| Vector-SEO | `/run Vector-SEO` | SEO & Discovery |
| Pulse-Content | `/run Pulse-Content` | Content Creation |
| Signal-Ops | `/run Signal-Ops` | Social Operations |
| Nexus-Analytics | `/run Nexus-Analytics` | Data & Metrics |

### CLI Commands
```
/run [AgentName]   — Launch a specific agent
/clear             — Clear the log stream
/status            — Show system status
```

---

## Customization

### Add Your Own Agents
1. Create your agent script in the `agents/` folder (e.g., `my-agent.ps1`).
2. Open `controller.js` and add your agent to the `AGENTS_DIR` mapping.
3. The dashboard will automatically pick it up on the next refresh.

### Modify the Dashboard
All styling is contained in `public/index.html`. The dashboard uses:
- **VT323** Google Font (pixel/retro aesthetic)
- **CSS Grid** layout for the main structure
- Pure **JavaScript** for state polling (no frameworks)

---

## Deployment

### Static Hosting (Netlify, Vercel, GitHub Pages)
Since the dashboard is a pure HTML/CSS/JS app, you can deploy `public/index.html` directly to any static hosting provider.

**Note:** For full functionality (agent execution), users will need to run the `controller.js` backend locally.

### VPS Deployment
1. Upload the entire `XAEON-Mission-Control` folder to your VPS.
2. Run `npm install` (if needed for any Node.js dependencies).
3. Start `controller.js` with `pm2` or `systemd` for background persistence.
4. Serve `public/index.html` via Nginx or Apache.

---

## Security Notes

- The dashboard is designed to run **locally by default**.
- Agent scripts are executed via `powershell -ExecutionPolicy Bypass`. Only run scripts you trust.
- The `controller.js` backend is intentionally minimal — extend it with authentication if exposing externally.
- **Never** commit credentials, API keys, or personal data to this repository.

---

## License

MIT License — Free to use, modify, and distribute.

---

## Credits

Built for the **XAEON Cloud** ecosystem by **DeWayn Blaze**.

Website: [xaeon.cloud](https://xaeon.cloud)

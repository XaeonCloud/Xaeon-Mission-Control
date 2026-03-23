const http = require('http');
const os = require('os');
const fs = require('fs');
const path = require('path');
const { exec } = require('child_process');

const PORT = 3001;
const WORKSPACE_DIR = 'C:\\Users\\sidek\\.openclaw\\workspace';
const STATE_FILE = path.join(WORKSPACE_DIR, 'public', 'office-state.json');
const AGENTS_DIR = path.join(WORKSPACE_DIR, 'agents');

const server = http.createServer((req, res) => {
    // CORS Headers
    res.setHeader('Access-Control-Allow-Origin', '*');
    res.setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
    res.setHeader('Access-Control-Allow-Headers', 'Content-Type');

    if (req.method === 'OPTIONS') { res.end(); return; }

    // 1. SYNC STATUS (Aggregates Vitals + Agent State)
    if (req.url === '/api/sync' && req.method === 'GET') {
        fs.readFile(STATE_FILE, 'utf8', (err, data) => {
            const state = err ? { office: { agents: [] } } : JSON.parse(data);
            const vitals = {
                cpu: Math.round(os.loadavg()[0] * 10), // Scale for %
                mem: Math.round(((os.totalmem() - os.freemem()) / os.totalmem()) * 100),
                uptime: os.uptime(),
                platform: os.platform()
            };
            res.end(JSON.stringify({ state, vitals }));
        });
    }

    // 2. COMMAND BRIDGE (Triggers Scripts)
    else if (req.url === '/api/run' && req.method === 'POST') {
        let body = '';
        req.on('data', c => body += c);
        req.on('end', () => {
            try {
                const { agentId } = JSON.parse(body);
                const scriptPath = path.join(AGENTS_DIR, `${agentId.toLowerCase()}.ps1`);
                console.log(`[OS] Launching: ${scriptPath}`);
                
                // ExecutionPolicy Bypass ensures it runs even if restricted
                exec(`powershell -ExecutionPolicy Bypass -File "${scriptPath}"`);
                res.end(JSON.stringify({ status: 'Launched' }));
            } catch (e) {
                res.statusCode = 500;
                res.end(JSON.stringify({ error: e.message }));
            }
        });
    }
    
    // 3. FILE BROWSER (Preview Workspace)
    else if (req.url === '/api/files' && req.method === 'GET') {
        fs.readdir(WORKSPACE_DIR, (err, files) => {
            res.end(JSON.stringify(files || []));
        });
    }
    
    else {
        res.statusCode = 404;
        res.end();
    }
});

server.listen(PORT, () => {
    console.log(`XAE Controller OS v1.0 active on http://localhost:${PORT}`);
});

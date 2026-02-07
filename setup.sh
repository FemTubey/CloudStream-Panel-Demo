#!/bin/bash

PORT=8000
KEY_FILE="CloudStream.sh"
HTML_FILE="panel.html"

echo "---------------------------------------"
echo "    CloudStream System Validator       "
echo "---------------------------------------"

# Check if the key file exists in the directory
if [ -f "$KEY_FILE" ]; then
    echo "✅ [FOUND] $KEY_FILE detected."
    echo "🚀 Generating Original CloudStream Panel..."

    # Write the ORIGINAL BLUE PANEL to panel.html
    cat << 'EOF' > $HTML_FILE
<!DOCTYPE html>
<html>
<head>
    <title>CloudStream | Original Panel</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body { background: #f0f2f5; font-family: 'Segoe UI', sans-serif; margin: 0; display: flex; }
        .sidebar { width: 250px; background: #2c3e50; color: white; height: 100vh; padding: 20px; }
        .main { flex: 1; padding: 40px; }
        .card { background: white; padding: 25px; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); border: 1px solid #ddd; }
        .btn { background: #3498db; color: white; border: none; padding: 10px 20px; border-radius: 6px; cursor: pointer; font-weight: bold; }
    </style>
</head>
<body>
    <div class="sidebar">
        <h2>CloudStream</h2>
        <p>Status: <span style="color:#2ecc71">Authorized</span></p>
        <hr style="border: 0; border-top: 1px solid #3e4f5f; margin: 20px 0;">
        <p>Dashboard</p><p>Servers</p><p>Billing</p><p>Settings</p>
    </div>
    <div class="main">
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:30px;">
            <h1>System Dashboard</h1>
            <button class="btn">Deploy New Node</button>
        </div>
        <div class="card">
            <h3>Infrastructure Load</h3>
            <canvas id="chart"></canvas>
        </div>
    </div>
    <script>
        new Chart(document.getElementById('chart'), {
            type: 'line',
            data: { labels: ['1m', '2m', '3m', '4m', '5m'], datasets: [{ label: 'Traffic (GB)', data: [12, 19, 13, 25, 22], borderColor: '#3498db', tension: 0.4 }] }
        });
    </script>
</body>
</html>
EOF

else
    echo "❌ [MISSING] $KEY_FILE not found."
    echo "⚠️  Generating Emergency Terminal Panel..."

    # Write the EMERGENCY TERMINAL to panel.html
    cat << 'EOF' > $HTML_FILE
<!DOCTYPE html>
<html>
<head>
    <title>CloudStream | Emergency Terminal</title>
    <style>
        body { background: #000; color: #0f0; font-family: 'Courier New', monospace; padding: 40px; margin: 0; }
        .error-header { color: #ff3e3e; font-weight: bold; border: 1px solid #ff3e3e; padding: 10px; display: inline-block; margin-bottom: 20px; }
        .prompt { color: #0f0; }
        input { background: none; border: none; color: #0f0; font-family: inherit; font-size: 16px; outline: none; width: 80%; }
    </style>
</head>
<body>
    <div class="error-header">[!] CRITICAL_ERROR: CLOUDSTREAM_PANEL_NOT_INSTALLED</div>
    <div style="margin-bottom: 20px;">> IF THE CLOUDSTREAM PANEL IS NOT INSTALLED USE THE TERMINAL INSTEAD.</div>
    
    <div id="history"></div>
    <div style="display:flex;">
        <span class="prompt">root@kernel:~#&nbsp;</span>
        <input type="text" id="cmd" autofocus>
    </div>

    <script>
        document.getElementById('cmd').addEventListener('keydown', function(e) {
            if (e.key === 'Enter') {
                const val = e.target.value;
                const hist = document.getElementById('history');
                hist.innerHTML += `<div>root@kernel:~# ${val}</div><div>Command executed: Process ${Math.floor(Math.random()*9000)}... OK.</div>`;
                e.target.value = "";
                window.scrollTo(0, document.body.scrollHeight);
            }
        });
    </script>
</body>
</html>
EOF
fi

# Launch the browser and server
echo "🚀 Hosting on http://localhost:$PORT"
if command -v open > /dev/null; then open "http://localhost:$PORT";
elif command -v xdg-open > /dev/null; then xdg-open "http://localhost:$PORT";
elif command -v start > /dev/null; then start "http://localhost:$PORT"; fi

python3 -m http.server $PORT
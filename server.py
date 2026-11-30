"""
Render Web Service Entrypoint with Keep-Alive Daemon
Runs the 24/7 master scheduler in background and serves a lightweight HTTP status server on $PORT.
"""

import os
import sys
import time
import threading
from http.server import HTTPServer, BaseHTTPRequestHandler
from datetime import datetime, timezone, timedelta
import requests

WORKSPACE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, WORKSPACE)

import vps_master_scheduler

class HealthHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        utc = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S UTC")
        pkt = (datetime.now(timezone.utc) + timedelta(hours=5)).strftime("%Y-%m-%d %I:%M:%S %p PKT")
        
        response_body = f"""<!DOCTYPE html>
<html>
<head>
<title>CryptoSignal247 Master Engine</title>
<style>
  body {{ background: #090a10; color: #fff; font-family: monospace; padding: 30px; text-align: center; }}
  .box {{ background: #10121d; border: 1px solid #00e5ff; border-radius: 8px; padding: 25px; max-width: 600px; margin: 0 auto; box-shadow: 0 0 20px rgba(0,229,255,0.2); }}
  h1 {{ color: #00e5ff; font-size: 20px; }}
  p {{ color: #a4adca; font-size: 13px; line-height: 1.6; }}
  .live {{ color: #00e676; font-weight: bold; }}
  a {{ color: #00e5ff; text-decoration: none; }}
</style>
</head>
<body>
  <div class="box">
    <h1>🚀 CryptoSignal247 24/7 Cloud Engine</h1>
    <p class="live">● ENGINE STATUS: ACTIVE & RUNNING 24/7</p>
    <p><b>Server Time:</b> {utc}<br><b>Pakistan Time:</b> {pkt}</p>
    <p><b>Active Screeners:</b> AIO-XRO, AIO-FVG, AIO-RSIEMA, AIO-RSIVWAP, AIO-SEMA, AIO-ORB</p>
    <p>Results deploy continuously to:<br><a href="https://blackberrien-excellent.github.io/cryptosignal247/" target="_blank">https://blackberrien-excellent.github.io/cryptosignal247/</a></p>
  </div>
</body>
</html>""".encode("utf-8")

        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(response_body)))
        self.end_headers()
        self.wfile.write(response_body)

    def log_message(self, format, *args):
        # Suppress verbose health check logs
        pass

def run_scheduler_daemon():
    print("[DAEMON] Starting 24/7 VPS Master Scheduler thread...", flush=True)
    try:
        vps_master_scheduler.main()
    except Exception as e:
        print(f"[DAEMON ERROR] Scheduler crashed: {e}", flush=True)

def run_keepalive_pinger():
    """Pings itself every 10 minutes to prevent Render free instance from sleeping."""
    time.sleep(30)
    render_url = os.environ.get("RENDER_EXTERNAL_URL", "")
    if not render_url:
        return
    print(f"[KEEPALIVE] Enabled for {render_url}", flush=True)
    while True:
        try:
            time.sleep(600)  # 10 minutes
            requests.get(render_url, timeout=10)
        except Exception:
            pass

def main():
    port = int(os.environ.get("PORT", 10000))
    print(f"[*] Starting HTTP Health Server on port {port}...", flush=True)

    # 1. Start Scheduler Daemon Thread
    t_sched = threading.Thread(target=run_scheduler_daemon, daemon=True)
    t_sched.start()

    # 2. Start Keepalive Pinger Thread
    t_ping = threading.Thread(target=run_keepalive_pinger, daemon=True)
    t_ping.start()

    # 3. Start HTTP Server
    server = HTTPServer(("0.0.0.0", port), HealthHandler)
    server.serve_forever()

if __name__ == "__main__":
    main()

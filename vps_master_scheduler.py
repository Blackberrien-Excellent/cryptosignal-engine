"""
========================================================================================
   24/7 VPS MASTER SCREENER SCHEDULER (NON-STOP AUTONOMOUS CLOCK ENGINE)
   Developed for Ghazi Abbas Haider | CryptoSignal247 | Blackberrien
========================================================================================
Schedule:
  - Synchronized to exact clock boundaries:
      Every 30 mins (at :00 and :30):
        Slot 0 (:00 or :30) -> AIO-RSIEMA
        Slot 1 (:00 or :30) -> AIO-RSIVWAP
        Slot 2 (:00 or :30) -> AIO-SEMA
        Slot 3 (:00 or :30) -> AIO-FVG
        Slot 4 (:00 or :30) -> AIO-XRO (15M)
        (Rotating 5-screener cycle across 2.5 hours)
      
      Every Hour at :45 PKT:
        -> AIO-ORB (4H Opening Range Breakout)

  - When started, it does NOT blast all screeners; it waits for its exact scheduled slot!
  - All screeners automatically upload updated HTML dashboards to GitHub Pages:
      https://blackberrien-excellent.github.io/cryptosignal247/
========================================================================================
"""

import os
import sys
import time
import subprocess
from datetime import datetime, timezone, timedelta

WORKSPACE = os.path.dirname(os.path.abspath(__file__))

ROTATING_SCREENERS = [
    {
        "name": "AIO-RSIEMA",
        "script": os.path.join(WORKSPACE, "AIO-RSIEMA", "test_run_rsiema.py"),
        "cwd": os.path.join(WORKSPACE, "AIO-RSIEMA"),
        "env": {},
        "target_url": "https://blackberrien-excellent.github.io/cryptosignal247/aio-rsiema.html"
    },
    {
        "name": "AIO-RSIVWAP",
        "script": os.path.join(WORKSPACE, "AIO-RSIVWAP", "test_run_rsivwap.py"),
        "cwd": os.path.join(WORKSPACE, "AIO-RSIVWAP"),
        "env": {},
        "target_url": "https://blackberrien-excellent.github.io/cryptosignal247/aio-rsivwap.html"
    },
    {
        "name": "AIO-SEMA",
        "script": os.path.join(WORKSPACE, "AIO-SEMA", "screener_sema.py"),
        "cwd": os.path.join(WORKSPACE, "AIO-SEMA"),
        "env": {},
        "target_url": "https://blackberrien-excellent.github.io/cryptosignal247/aio-sema.html"
    },
    {
        "name": "AIO-FVG",
        "script": os.path.join(WORKSPACE, "AIO-FVG", "test_run_fvg.py"),
        "cwd": os.path.join(WORKSPACE, "AIO-FVG"),
        "args": ["15m"],
        "env": {"SCAN_TF": "15m"},
        "target_url": "https://blackberrien-excellent.github.io/cryptosignal247/aio-fvg.html"
    },
    {
        "name": "AIO-XRO",
        "script": os.path.join(WORKSPACE, "AIO-XRO", "aio_xro_bot.py"),
        "cwd": os.path.join(WORKSPACE, "AIO-XRO"),
        "env": {"SCAN_TF": "15m"},
        "target_url": "https://blackberrien-excellent.github.io/cryptosignal247/index.html"
    }
]

ORB_SCREENER = {
    "name": "AIO-ORB",
    "script": os.path.join(WORKSPACE, "AIO-ORB", "aio_orb_screener.py"),
    "cwd": os.path.join(WORKSPACE, "AIO-ORB"),
    "env": {},
    "target_url": "https://blackberrien-excellent.github.io/cryptosignal247/aio-orb.html"
}

def get_utc_now():
    return datetime.now(timezone.utc)

def get_pkt_now():
    return get_utc_now() + timedelta(hours=5)

def format_time_banner():
    utc = get_utc_now().strftime("%Y-%m-%d %H:%M:%S UTC")
    pkt = get_pkt_now().strftime("%Y-%m-%d %I:%M:%S %p PKT")
    return f"[UTC: {utc} | PKT: {pkt}]"

def execute_screener(item):
    name = item["name"]
    script = item["script"]
    cwd = item["cwd"]
    extra_env = item.get("env", {})
    extra_args = item.get("args", [])

    print("\n" + "=" * 80)
    print(f"🚀 EXECUTING SCHEDULED SCAN: {name}")
    print(f"   Time:   {format_time_banner()}")
    print(f"   Script: {script}")
    print(f"   Target: {item['target_url']}")
    print("=" * 80 + "\n", flush=True)

    env = os.environ.copy()
    env.update(extra_env)
    cmd = [sys.executable, script] + extra_args

    start_time = time.time()
    try:
        process = subprocess.Popen(
            cmd,
            cwd=cwd,
            env=env,
            stdout=sys.stdout,
            stderr=sys.stderr
        )
        process.communicate()
        elapsed = time.time() - start_time

        if process.returncode == 0:
            print(f"\n[✓ SUCCESS] {name} completed in {elapsed:.1f}s and auto-deployed to Website!\n", flush=True)
        else:
            print(f"\n[✗ WARNING] {name} exited with status code {process.returncode} in {elapsed:.1f}s\n", flush=True)
    except Exception as e:
        print(f"\n[✗ ERROR] Exception running {name}: {e}\n", flush=True)

def main():
    print("""
╔═══════════════════════════════════════════════════════════════════════════════╗
║         AIO 24/7 VPS MASTER SCREENER SCHEDULER (NON-STOP CLOCK DAEMON)        ║
║                  Created For: Ghazi Abbas Haider                              ║
╚═══════════════════════════════════════════════════════════════════════════════╝
    """)
    print(f"System Initialized at {format_time_banner()}\n")
    print("Rotation Order (Every 30 mins at :00 and :30 boundaries):")
    for i, s in enumerate(ROTATING_SCREENERS):
        print(f"  [{i+1}] {s['name']:<12} -> {s['target_url']}")
    print(f"  [★] {ORB_SCREENER['name']:<12} -> {ORB_SCREENER['target_url']} (Every Hour at :45 PKT)")
    print("-" * 80)

    last_orb_hour_pkt = -1
    last_executed_slot = -1

    max_runtime_hours = float(os.environ.get("MAX_RUNTIME_HOURS", 0))
    start_time = time.time()
    if max_runtime_hours > 0:
        print(f"[*] Cloud Runner Cycle Cap: {max_runtime_hours:.1f} hours max runtime per job.")

    while True:
        # Check max runtime for cloud rolling cycles
        if max_runtime_hours > 0 and (time.time() - start_time) >= (max_runtime_hours * 3600):
            print(f"\n[🔄 CYCLE COMPLETE] Reached {max_runtime_hours}h limit. Gracefully handing over to next runner...")
            break

        now_utc = get_utc_now()
        now_pkt = get_pkt_now()
        cur_minute = now_pkt.minute
        cur_hour = now_pkt.hour

        # 1. Check AIO-ORB trigger (Runs every hour at :45 PKT, window 45..48)
        if cur_minute >= 45 and cur_minute <= 48 and cur_hour != last_orb_hour_pkt:
            print(f"\n[⏰ TIME HIT :45] Launching AIO-ORB for {cur_hour}:00 PKT session...")
            execute_screener(ORB_SCREENER)
            last_orb_hour_pkt = cur_hour
            continue

        # 2. Check 30-minute rotating slot boundaries (:00 to :03 OR :30 to :33)
        total_slots_today = (now_utc.hour * 60 + now_utc.minute) // 30
        minute_in_half_hour = now_utc.minute % 30

        if minute_in_half_hour < 4 and total_slots_today != last_executed_slot:
            slot_idx = total_slots_today % len(ROTATING_SCREENERS)
            target = ROTATING_SCREENERS[slot_idx]
            print(f"\n[⏰ ROTATION SLOT TRIGGER] Slot #{slot_idx+1}: Launching {target['name']}...")
            execute_screener(target)
            last_executed_slot = total_slots_today
            continue

        # 3. If no event due right now, calculate next event and show clean countdown
        # Next 30-min slot
        mins_to_next_30 = 30 - minute_in_half_hour
        next_slot_num = total_slots_today + 1
        next_rot_name = ROTATING_SCREENERS[next_slot_num % len(ROTATING_SCREENERS)]["name"]

        # Next ORB (:45 of current or next hour)
        if cur_minute < 45:
            mins_to_orb = 45 - cur_minute
        else:
            mins_to_orb = 60 - cur_minute + 45

        # Print status line and sleep 15 seconds
        next_event = f"Next Rotation: {next_rot_name} in {mins_to_next_30}m | Next AIO-ORB in {mins_to_orb}m"
        print(f"\r[STATUS {now_pkt.strftime('%I:%M:%S %p PKT')}] {next_event}   ", end="", flush=True)
        time.sleep(15)

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\n\n[!] VPS Master Scheduler stopped by user.")
        sys.exit(0)

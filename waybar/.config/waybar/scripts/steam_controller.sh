#!/usr/bin/env python3
import glob, json, os, select, time

CACHE_FILE = "/tmp/steam_controller_bat.json"

def load_cache():
    try:
        with open(CACHE_FILE) as f:
            data = json.load(f)
            if time.time() - data.get("ts", 0) < 3600:
                return data.get("perc"), data.get("charging", False)
    except Exception:
        pass
    return None, False

def save_cache(perc, charging):
    try:
        with open(CACHE_FILE, "w") as f:
            json.dump({"ts": time.time(), "perc": perc, "charging": charging}, f)
    except Exception:
        pass

target = None
for p in sorted(glob.glob("/sys/class/hidraw/hidraw*")):
    real = os.path.realpath(p)
    if "28DE:1304" in real and ":1.3/" in real:
        target = "/dev/" + os.path.basename(p)
        break

if not target:
    print(json.dumps({"text": "", "class": "disconnected"}))
    raise SystemExit(0)

try:
    fd = os.open(target, os.O_RDONLY | os.O_NONBLOCK)
    end = time.time() + 0.6
    seen_active = False
    bat_perc, charging = load_cache()

    while time.time() < end:
        r, _, _ = select.select([fd], [], [], 0.2)
        if not r:
            break
        data = os.read(fd, 64)
        if not data:
            continue
        seen_active = True
        if data[0] == 0x43 and len(data) >= 3:
            perc = data[2]
            if 0 <= perc <= 100:
                bat_perc = perc
                charging = (data[1] == 2)
                save_cache(bat_perc, charging)
                break

    os.close(fd)

    if seen_active:
        if bat_perc is not None:
            cls = "charging" if charging else ("low" if bat_perc <= 20 else "connected")
            print(json.dumps({
                "text": f"󰓓 {bat_perc}%",
                "tooltip": f"Steam Controller ({bat_perc}%)",
                "class": cls
            }))
        else:
            print(json.dumps({"text": "󰓓", "tooltip": "Steam Controller verbunden", "class": "connected"}))
        raise SystemExit(0)
except Exception:
    pass

print(json.dumps({"text": "", "class": "disconnected"}))

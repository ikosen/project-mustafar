#!/usr/bin/env python3
"""Project Mustafar — Home Assistant WebSocket -> SwayNC Desktop Notifications."""

import asyncio
import json
import pathlib
import subprocess
import sys
import websockets

HA_WS_URL = "wss://smarthome.home.borynsky.de/api/websocket"
TOKEN_FILE = pathlib.Path.home() / ".config/mustafar-secrets/ha-token"
EVENT_TYPE = "mustafar_notify"
VALID_URGENCY = {"low", "normal", "critical"}


def send_notification(data: dict) -> None:
    title = str(data.get("title") or "Home Assistant")
    message = str(data.get("message") or "")
    urgency = str(data.get("urgency") or "normal").lower()
    if urgency not in VALID_URGENCY:
        urgency = "normal"
    icon = str(data.get("icon") or "dialog-information")

    cmd = ["notify-send", "-a", "Home Assistant", "-u", urgency, "-i", icon]
    if "timeout" in data and data["timeout"] is not None:
        cmd += ["-t", str(int(data["timeout"]))]
    cmd += [title, message]
    subprocess.run(cmd, check=False)


async def listen() -> None:
    token = TOKEN_FILE.read_text(encoding="utf-8").strip()
    backoff = 2

    while True:
        try:
            async with websockets.connect(
                HA_WS_URL, ping_interval=30, ping_timeout=10
            ) as ws:
                # 1. Handshake & Auth
                msg = json.loads(await ws.recv())
                if msg.get("type") != "auth_required":
                    raise RuntimeError(f"Unexpected greeting: {msg}")

                await ws.send(json.dumps({"type": "auth", "access_token": token}))
                auth = json.loads(await ws.recv())
                if auth.get("type") != "auth_ok":
                    raise RuntimeError(f"HA auth failed: {auth}")

                # 2. Subscribe to custom event
                await ws.send(
                    json.dumps(
                        {
                            "id": 1,
                            "type": "subscribe_events",
                            "event_type": EVENT_TYPE,
                        }
                    )
                )
                print(
                    f"[ha-notify] Connected & subscribed to '{EVENT_TYPE}'", flush=True
                )
                backoff = 2

                # 3. Event loop
                async for raw in ws:
                    payload = json.loads(raw)
                    if payload.get("type") == "event":
                        event_data = payload.get("event", {}).get("data") or {}
                        send_notification(event_data)

        except Exception as exc:
            print(
                f"[ha-notify] Connection lost ({exc}), retrying in {backoff}s...",
                file=sys.stderr,
                flush=True,
            )
            await asyncio.sleep(backoff)
            backoff = min(backoff * 2, 60)


if __name__ == "__main__":
    asyncio.run(listen())

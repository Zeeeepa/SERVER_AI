#!/bin/bash
cd "$HOME/SERVER_AI"
set -a; source .env; set +a

echo "🚀 Starting SERVER_AI v6..."
docker start conductor 2>/dev/null || true

# OpenClaw via systemd user service (preferred)
systemctl --user start openclaw-gateway 2>/dev/null || \
  nohup openclaw gateway --port $OPENCLAW_PORT > openclaw.log 2>&1 &

# Wait helpers
wait_for_port() {
  local port=$1 timeout=40
  for i in $(seq 1 $timeout); do
    if nc -z localhost "$port" 2>/dev/null; then return 0; fi
    sleep 1
  done
}
wait_for_port $CONDUCTOR_PORT
wait_for_port $OPENCLAW_PORT

echo "🌐 Conductor → http://$(hostname -I | awk '{print $1}'):$CONDUCTOR_PORT"
echo "🌐 OpenClaw   → http://$(hostname -I | awk '{print $1}'):$OPENCLAW_PORT"
echo "✅ SERVER_AI v6 running!"

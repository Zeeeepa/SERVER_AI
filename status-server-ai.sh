#!/bin/bash
echo "📊 SERVER_AI v6 Status"
docker ps | grep -q conductor && echo "✅ Conductor running" || echo "❌ Conductor stopped"
systemctl --user status openclaw-gateway --no-pager 2>/dev/null || pgrep -f "openclaw gateway" >/dev/null && echo "✅ OpenClaw running" || echo "❌ OpenClaw stopped"
echo "Ports:"
netstat -tlnp 2>/dev/null | grep -E ":8080|:18789" || ss -tlnp | grep -E ":8080|:18789"

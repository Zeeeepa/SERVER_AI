#!/bin/bash
echo "🛑 Stopping SERVER_AI v6..."
docker stop conductor 2>/dev/null || true
systemctl --user stop openclaw-gateway 2>/dev/null || pkill -f "openclaw gateway" 2>/dev/null || true
echo "✅ All services stopped"

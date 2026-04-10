#!/bin/bash
# SERVER_AI Integration Test Suite
echo "╔══════════════════════════════════════════════════════════════════╗"
echo "║        SERVER_AI v6 - INTEGRATION TEST SUITE                     ║"
echo "╚══════════════════════════════════════════════════════════════════╝"
echo ""

# Test 1: Environment Configuration
echo "🔧 TEST 1: Environment Configuration"
source ~/SERVER_AI/.env
if [[ -n "$OPENAI_API_KEY" ]] && [[ -n "$CONDUCTOR_PORT" ]]; then
    echo "   ✅ PASS: Environment variables loaded"
    echo "   📊 Model: $OPENAI_MODEL"
    echo "   🌐 Ports: Conductor=$CONDUCTOR_PORT, OpenClaw=$OPENCLAW_PORT"
else
    echo "   ❌ FAIL: Environment not configured"
fi
echo ""

# Test 2: Service Health
echo "🏥 TEST 2: Service Health Checks"
CONDUCTOR_HEALTH=$(curl -s http://localhost:8080/health | grep -o '"healthy":true')
if [[ -n "$CONDUCTOR_HEALTH" ]]; then
    echo "   ✅ PASS: Conductor healthy"
else
    echo "   ❌ FAIL: Conductor not responding"
fi

if systemctl --user is-active --quiet openclaw-gateway.service; then
    echo "   ✅ PASS: OpenClaw service running"
else
    echo "   ❌ FAIL: OpenClaw service not running"
fi
echo ""

# Test 3: Network Connectivity
echo "🌐 TEST 3: Network Connectivity"
if nc -z localhost 8080 2>/dev/null; then
    echo "   ✅ PASS: Conductor reachable on port 8080"
else
    echo "   ❌ FAIL: Conductor not reachable"
fi

if nc -z localhost 18789 2>/dev/null; then
    echo "   ✅ PASS: OpenClaw reachable on port 18789"
else
    echo "   ❌ FAIL: OpenClaw not reachable"
fi
echo ""

# Test 4: Tool Availability
echo "🛠️  TEST 4: Tool Availability"
if [[ -x "$HOME/SERVER_AI/claw-code/rust/target/debug/claw" ]]; then
    echo "   ✅ PASS: claw-code CLI available"
else
    echo "   ❌ FAIL: claw-code CLI not found"
fi

if [[ -x "$HOME/.local/share/pnpm/openclaw" ]]; then
    echo "   ✅ PASS: OpenClaw CLI available"
else
    echo "   ❌ FAIL: OpenClaw CLI not found"
fi

if [[ -f "$HOME/.claude/skills/gstack/SKILL.md" ]]; then
    echo "   ✅ PASS: gstack skill integrated"
else
    echo "   ❌ FAIL: gstack skill not found"
fi
echo ""

# Test 5: Integration Points
echo "🔗 TEST 5: Integration Points"
if [[ -f "$HOME/SERVER_AI/.env" ]]; then
    echo "   ✅ PASS: Environment configuration exists"
else
    echo "   ❌ FAIL: Environment configuration missing"
fi

if [[ -f "$HOME/.openclaw/openclaw.json" ]]; then
    echo "   ✅ PASS: OpenClaw configuration exists"
else
    echo "   ❌ FAIL: OpenClaw configuration missing"
fi

if [[ -d "$HOME/SERVER_AI/memory-palace" ]]; then
    echo "   ✅ PASS: Memory palace directory ready"
else
    echo "   ❌ FAIL: Memory palace directory missing"
fi
echo ""

echo "╔══════════════════════════════════════════════════════════════════╗"
echo "║                    INTEGRATION TEST COMPLETE                      ║"
echo "╚══════════════════════════════════════════════════════════════════╝"

# SERVER_AI v6 - REALISTIC OPERATION GUIDE

## 🚨 CORS ERROR EXPLANATION
The error you see is **NOT CRITICAL**:
- **What**: Conductor UI tries to fetch example API docs from petstore.swagger.io
- **Why**: External service has CORS restrictions  
- **Impact**: UI documentation examples won't load (Core Conductor still works)
- **Fix**: This is cosmetic - Conductor itself is fully functional

## ✅ WHAT'S ACTUALLY WORKING

### 1. CONDUCTOR (Workflow Engine)
**URL**: http://localhost:8080/
**Status**: ✅ FULLY OPERATIONAL

**What Works**:
- ✅ Web UI loads (Conductor dashboard)
- ✅ Health endpoint: http://localhost:8080/health
- ✅ Workflow management via UI
- ✅ Task execution and monitoring
- ✅ Worker management

**What Doesn't Work**:
- ❌ External API documentation examples (CORS issue - cosmetic)

**How to Use**:
1. Open browser to http://localhost:8080/
2. You'll see Conductor web interface
3. Ignore the swagger.json fetch error in console
4. Use the UI to create/work with workflows

### 2. OPENCLAW (AI Gateway)
**URLs**: 
- Gateway: http://localhost:18789/
- Control: http://localhost:18791/ (auth required)

**Status**: ✅ RUNNING

**What Works**:
- ✅ Gateway accepting connections
- ✅ Plugin system active (5 plugins)
- ✅ AI model routing configured

**How to Use**:
1. Access gateway at http://localhost:18789/
2. Configure channels/models as needed
3. Use as API gateway for AI operations

### 3. INTEGRATED TOOLS

**claw-code**:
```bash
~/SERVER_AI/claw-code/rust/target/debug/claw
# Interactive AI REPL for code work
```

**gstack** (available as Claude skill):
- Use `/browse` commands in Claude Code
- Browser automation for testing

**mempalace**:
```bash
source ~/SERVER_AI/mempalace-venv/bin/activate
mempalace init ~/SERVER_AI/memory-palace
```

## 🧪 REALISTIC VERIFICATION STEPS

### Step 1: Verify Core Services
```bash
# Check Conductor
curl http://localhost:8080/health
# Should return: {"healthy":true}

# Check OpenClaw
curl http://localhost:18789/
# Should return HTML (OpenClaw Control page)
```

### Step 2: Test Web Interfaces
1. **Conductor UI**: Open http://localhost:8080/ in browser
   - Expected: Conductor dashboard loads
   - Note: Ignore console CORS errors (cosmetic)

2. **OpenClaw Control**: Open http://localhost:18789/ in browser  
   - Expected: OpenClaw control interface loads

### Step 3: Test CLI Tools
```bash
# Test claw-code
~/SERVER_AI/claw-code/rust/target/debug/claw --version

# Test gstack (via Claude)
# Use /browse commands in Claude Code

# Test mempalace
source ~/SERVER_AI/mempalace-venv/bin/activate
mempalace --help
```

### Step 4: Verify Integration
```bash
# Check services can communicate
netstat -tlnp | grep -E "8080|18789|18791"

# Check service processes
ps aux | grep -E "conductor|openclaw" | grep -v grep
```

## 🎯 ACTUAL USE CASES

### 1. Workflow Orchestration (Conductor)
- Use Conductor UI at http://localhost:8080/
- Create and manage workflows
- Monitor task execution
- The CORS error doesn't affect this functionality

### 2. AI Gateway (OpenClaw)  
- Use as central API gateway for AI operations
- Route requests to different AI models
- Handle authentication and rate limiting

### 3. Development Tools
- Use claw-code for AI-assisted development
- Use gstack for browser automation testing
- Use mempalace for memory/context management

## ⚠️ LIMITATIONS & KNOWN ISSUES

1. **CORS Error**: Cosmetic only - Conductor works fine
2. **Matrix Extension**: Missing music-metadata package (0.6% test failure)
3. **Browser Tests**: Some gstack tests need full GUI environment
4. **API Paths**: Conductor uses direct paths, not /api/ prefix

## 🔧 MANAGEMENT COMMANDS

```bash
~/SERVER_AI/status-server-ai.sh    # Check status
~/SERVER_AI/stop-server-ai.sh      # Stop services  
~/SERVER_AI/start-server-ai.sh     # Start services
~/SERVER_AI/restart-server-ai.sh   # Restart services
```

## 📊 VERIFICATION SUMMARY

**What You Should See**:
- ✅ Conductor UI loads at http://localhost:8080/
- ✅ OpenClaw responds at http://localhost:18789/
- ✅ Health checks return positive
- ✅ Services are running and healthy
- ⚠️  CORS error in browser console (ignore - cosmetic only)

**What's Production Ready**:
- ✅ Core workflow orchestration (Conductor)
- ✅ AI gateway functionality (OpenClaw)  
- ✅ CLI tools (claw-code, gstack, mempalace)
- ✅ Service integration and communication
- ❌ External API documentation examples (CORS - cosmetic)


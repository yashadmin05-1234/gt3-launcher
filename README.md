# GT3 Agent Launcher

Simple PowerShell launcher for the GT3 source agent. Downloads and runs the agent with a single command.

## Usage

### Basic
```powershell
.\Launch-GT3Agent.ps1 -Token "your-session-token"
```

### Custom Server
```powershell
.\Launch-GT3Agent.ps1 -Token "your-session-token" -Server "http://localhost:3001"
```

## What it does

1. Downloads `agent.exe` from `{Server}/agent.exe`
2. Saves to `%TEMP%\gt3-agent.exe`
3. Runs the agent with your token and server URL
4. Cleans up the temp file on exit

## Requirements

- Windows PowerShell 5.1+ or PowerShell Core 7+
- Internet connection to download the agent

## Parameters

| Parameter | Required | Default | Description |
|-----------|----------|---------|-------------|
| `-Token` | Yes | - | Session token from GT3 controller |
| `-Server` | No | `https://gt3-signal.up.railway.app` | Signaling server URL |

## Example Session Flow

1. Create session in GT3 controller web UI
2. Copy the session token
3. Run launcher on source machine:
   ```powershell
   .\Launch-GT3Agent.ps1 -Token "abc123def456"
   ```
4. Connect from client app using the session ID

## Troubleshooting

**Download fails:**
- Check internet connection
- Verify server URL is correct
- Ensure server has `/agent.exe` endpoint configured

**Agent fails to start:**
- Verify token is valid (not expired)
- Check server is reachable
- Review agent error messages

## Development

To use with local signaling server:
```powershell
.\Launch-GT3Agent.ps1 -Token "token" -Server "http://localhost:3001"
```

Ensure your local server has `AGENT_EXE_URL` or `AGENT_EXE_PATH` configured.

# Git Setup Instructions

Since git is not currently installed on this system, follow these steps once git is available:

## 1. Install Git

Download and install Git for Windows from: https://git-scm.com/download/win

## 2. Initialize Launcher Repository

```powershell
cd C:\Users\User\Desktop\gt3-launcher
git init
git add .
git commit -m "Initial commit: GT3 agent launcher"
```

## 3. Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `gt3-launcher`
3. Description: "PowerShell launcher for GT3 remote desktop agent"
4. Public or Private (your choice)
5. **Do NOT** initialize with README (we already have one)
6. Click "Create repository"

## 4. Push to GitHub

```powershell
git remote add origin https://github.com/YOUR_USERNAME/gt3-launcher.git
git branch -M main
git push -u origin main
```

## 5. Push GT3 Main Repository Changes

```powershell
cd C:\Users\User\Desktop\GT3

# Stage all changes
git add .

# Commit signaling server and config changes
git commit -m "Add Railway server config and agent download endpoint

- Created config/server.ts with Railway URL
- Updated all localhost:3001 references to use SERVER_URL
- Added /agent.exe endpoint to signaling server
- Updated agentCommand to use powershell iwr download
- Added client-app Esc key to exit control mode
- Added resolution label to toolbar
- Updated env examples for local dev"

# Push to your remote
git push
```

## Repository Structure

After setup, you'll have:

- **gt3-launcher** (new repo): Standalone launcher script
- **GT3** (existing repo): Main application with signaling server updates

## Optional: Add Launcher to GT3 as Submodule

If you want to keep them linked:

```powershell
cd C:\Users\User\Desktop\GT3
git submodule add https://github.com/YOUR_USERNAME/gt3-launcher.git launcher
git commit -m "Add launcher as submodule"
git push
```

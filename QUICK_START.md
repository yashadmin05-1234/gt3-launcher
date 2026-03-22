# Quick Git Setup

After installing Git for Windows, **close and reopen your terminal**, then run:

## 1. Initialize Launcher Repo

```powershell
cd C:\Users\User\Desktop\gt3-launcher
git init
git add .
git commit -m "Initial commit: GT3 agent launcher"
```

## 2. Commit GT3 Changes

```powershell
cd C:\Users\User\Desktop\GT3
git add .
git commit -m "Add Railway server config and agent download endpoint

- Created config/server.ts with Railway URL
- Updated all localhost:3001 references to use SERVER_URL
- Added /agent.exe endpoint to signaling server
- Updated agentCommand to use powershell iwr download
- Added client-app Esc key to exit control mode
- Added resolution label to toolbar
- Updated env examples for local dev"
```

## 3. Push to GitHub

### For launcher (new repo):
```powershell
cd C:\Users\User\Desktop\gt3-launcher
git remote add origin https://github.com/YOUR_USERNAME/gt3-launcher.git
git branch -M main
git push -u origin main
```

### For GT3 (existing repo):
```powershell
cd C:\Users\User\Desktop\GT3
git push
```

---

**Note:** Create the GitHub repositories first at https://github.com/new before pushing.

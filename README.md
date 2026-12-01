<div align="center">

# ⚡ PowerShell Shortcut Scripts

**A modular, high-speed collection of PowerShell scripts, aliases, and terminal shortcuts to automate daily developer & sysadmin workflows.**

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%20%7C%207%2B-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](#-prerequisites)
[![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Cross--Platform-0078D6?style=for-the-badge&logo=windows&logoColor=white)](#-quick-start)
[![License](https://img.shields.io/badge/License-MIT-success?style=for-the-badge)](#-contributing)
[![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-brightgreen?style=for-the-badge)](#-contributing)

[🚀 Quick Start](#-quick-start) • [📂 Script Explorer](#-interactive-script-explorer) • [🗺️ Architecture](#-workflow-architecture) • [🔗 Profile Setup](#-profile-integration) • [🛠️ Troubleshooting](#-troubleshooting)

</div>

---

## 🧭 Navigation & Interactive Features

This README uses GitHub-native interactive elements:
* **Collapsible Accordions (`<details>`):** Click any category or setup step to expand code snippets and parameter guides.
* **Mermaid Architecture Diagram:** Visualizes how your `$PROFILE` routes short terminal aliases to modular `.ps1` scripts.
* **GitHub Callout Alerts:** Highlights critical execution policy requirements and security tips.
* **Interactive Task Checklist:** Track your local setup and script customization progress.

---

## 🛠️ Prerequisites & Setup Checklist

> [!IMPORTANT]
> PowerShell blocks local script execution by default on Windows. You must set the execution policy to `RemoteSigned` for the current user before running any shortcut scripts.

### Setup Progress Tracker
- [ ] Verify PowerShell version (`$PSVersionTable.PSVersion` >= 5.1 or 7.x)
- [ ] Configure `RemoteSigned` execution policy
- [ ] Clone the repository to a permanent local directory
- [ ] Link aliases in your PowerShell `$PROFILE`
- [ ] Reload shell and test your first shortcut command

<details>
<summary><b>📋 Click to expand: Step 1 — Execution Policy & Environment Check</b></summary>

<br>

Run the following commands in your PowerShell terminal:

```powershell
# 1. Check your PowerShell version
$PSVersionTable.PSVersion

# 2. Allow locally created and signed remote scripts
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
```

</details>

---

## 🚀 Quick Start

<details open>
<summary><b>⚡ Click to collapse/expand: Clone & Run in 30 Seconds</b></summary>

<br>

```powershell
# Clone the repository
git clone https://github.com/yourusername/powershell-shortcuts.git
cd powershell-shortcuts

# Execute a script directly with parameters
.\scripts\system\Clean-TempFiles.ps1 -WhatIf
```

</details>

---

## 🗺️ Workflow Architecture

```mermaid
flowchart LR
    A[Terminal Input<br/>e.g., 'gsync'] --> B{PowerShell $PROFILE}
    B -->|Alias Lookup| C[scripts/devops/Quick-GitSync.ps1]
    B -->|Alias Lookup| D[scripts/system/Clean-TempFiles.ps1]
    B -->|Alias Lookup| E[scripts/network/Find-PortProcess.ps1]
    C --> F[Automated Execution & Output]
    D --> F
    E --> F
    style A fill:#1e293b,stroke:#38bdf8,stroke-width:2px,color:#fff
    style B fill:#0f172a,stroke:#818cf8,stroke-width:2px,color:#fff
    style F fill:#064e3b,stroke:#34d399,stroke-width:2px,color:#fff
```

---

## 📂 Interactive Script Explorer

Click on any domain below to inspect available scripts, aliases, flags, and copy-paste usage examples.

<details>
<summary><b>🖥️ 1. System & Maintenance Shortcuts (3 Scripts)</b></summary>

<br>

| Script | Alias | Description | Key Parameters |
| :--- | :--- | :--- | :--- |
| `Clean-TempFiles.ps1` | `clean` | Purges user and Windows temp directories safely. | `-Force`, `-WhatIf` |
| `Get-SystemHealth.ps1` | `sysinfo` | Displays CPU, RAM, disk usage, and uptime summary. | `-Detailed`, `-ExportJson` |
| `Restart-Explorer.ps1` | `rexp` | Gracefully restarts `explorer.exe` to fix UI freezes. | `-NoPrompt` |

**Example Usage:**
```powershell
# Preview files to be deleted without removing them
clean -WhatIf

# Generate a detailed system health snapshot
sysinfo -Detailed
```

</details>

<details>
<summary><b>🔀 2. Git & DevOps Shortcuts (3 Scripts)</b></summary>

<br>

| Script | Alias | Description | Key Parameters |
| :--- | :--- | :--- | :--- |
| `Quick-GitSync.ps1` | `gsync` | Stages all changes, commits with a message, and pushes. | `-Message`, `-Branch` |
| `Clean-GitBranches.ps1` | `gclean` | Deletes local branches already merged into `main`. | `-DryRun`, `-BaseBranch` |
| `New-ProjectScaffold.ps1` | `mkproj` | Creates a standardized project folder + `.gitignore`. | `-Name`, `-Template` |

**Example Usage:**
```powershell
# Rapidly commit and push current work
gsync -Message "feat: add port scanner shortcut"

# Clean up stale local git branches
gclean -DryRun
```

</details>

<details>
<summary><b>🌐 3. Networking & Port Utilities (2 Scripts)</b></summary>

<br>

| Script | Alias | Description | Key Parameters |
| :--- | :--- | :--- | :--- |
| `Find-PortProcess.ps1` | `port` | Identifies the process name and PID using a local port. | `-Port`, `-Kill` |
| `Test-EndpointLatency.ps1` | `pingx` | Runs multi-hop latency and DNS resolution checks. | `-Host`, `-Count` |

**Example Usage:**
```powershell
# Find and terminate whatever is blocking port 3000
port -Port 3000 -Kill
```

</details>

---

## 🔗 Profile Integration

To use short aliases (`clean`, `gsync`, `port`) from any directory, wire this repository into your `$PROFILE`.

> [!TIP]
> Dot-sourcing a single loader script (`Load-Shortcuts.ps1`) keeps your `$PROFILE` clean and automatically registers new scripts whenever you pull updates from Git.

<details>
<summary><b>⚙️ Click to expand: Automatic Profile Loader Setup</b></summary>

<br>

1. **Create or open your PowerShell profile:**
   ```powershell
   if (!(Test-Path -Path $PROFILE)) {
       New-Item -ItemType File -Path $PROFILE -Force
   }
   notepad $PROFILE
   ```

2. **Add the following loader block to `$PROFILE`:**
   ```powershell
   # ==========================================
   # PowerShell Shortcut Scripts Loader
   # ==========================================
   $ShortcutRepoPath = "C:\Tools\powershell-shortcuts"

   if (Test-Path "$ShortcutRepoPath\Load-Shortcuts.ps1") {
       . "$ShortcutRepoPath\Load-Shortcuts.ps1"
   }
   ```

3. **Reload your current terminal session:**
   ```powershell
   . $PROFILE
   ```

</details>

---

## 🛠️ Troubleshooting

<details>
<summary><b>❓ "File cannot be loaded because running scripts is disabled on this system"</b></summary>

<br>

Your execution policy is set to `Restricted`. Fix it for your user account:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```
</details>

<details>
<summary><b>❓ "Security Warning: Run only scripts that you trust" (Downloaded via ZIP)</b></summary>

<br>

Windows marks files downloaded from the internet with a `Zone.Identifier` stream. Unblock all scripts in the repo at once:
```powershell
Get-ChildItem -Path .\scripts -Recurse -Filter *.ps1 | Unblock-File
```
</details>

<details>
<summary><b>❓ Alias not recognized after updating the repository</b></summary>

<br>

Reload your profile to register newly added scripts:
```powershell
. $PROFILE
```
</details>

---

## 🤝 Contributing

Contributions are welcome! To keep the repository consistent and discoverable:

1. **Fork** the repository and create a feature branch (`git checkout -b feat/my-shortcut`).
2. **Follow Verb-Noun naming** (`Get-`, `Set-`, `New-`, `Find-`, `Clean-`) approved by `Get-Verb`.
3. **Include Comment-Based Help** (`.SYNOPSIS`, `.PARAMETER`, `.EXAMPLE`) at the top of every `.ps1` file.
4. **Update the Interactive Script Explorer** table in this `README.md`.
5. **Open a Pull Request**.

---

<div align="center">
  <sub>Built for speed in the terminal • <a href="#-powershell-shortcut-scripts">Back to Top ↑</a></sub>
</div>

# dtctl for VS Code — Windows Launcher

---

> **Disclaimer:** This is an independent community tool and is not an official product of Dynatrace or Microsoft. It is not supported, endorsed, or warranted by either company. Use at your own discretion. Do not contact Dynatrace or Microsoft support regarding this extension.

---

Zero-install Dynatrace Platform tooling inside VS Code. No CLI, no admin rights, no installer.

## Requirements

- [VS Code](https://code.visualstudio.com) — user install (no admin required)

## How to use

1. Download or clone this repo to your machine
2. Double-click **`launch.bat`**
3. VS Code opens with the dtctl extension loaded
4. `Ctrl+Shift+P` → **dtctl: Login (browser)** → paste your tenant URL → sign in

The launcher finds VS Code automatically — no command line needed.

## What it does

- **DQL Query Runner** — run DQL queries, view results as table/JSON, export CSV
- **Tenant Explorer** — browse dashboards, notebooks, workflows, SLOs in the sidebar
- **GitHub Copilot Chat** — 16 dtctl tools available in Copilot Agent mode automatically
- **Claude / MCP** — MCP server auto-discovered, zero configuration

## Login

Browser login uses Dynatrace SSO (SSO, MFA, everything as normal). No OAuth client or API token needed. Tokens are stored locally as files owned by your user account — nothing touches the OS keychain.

To sign out: `Ctrl+Shift+P` → **dtctl: Logout (browser login)**

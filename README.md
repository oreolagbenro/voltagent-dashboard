# ⚡ VoltAgent — Subagent & Skill Library

A searchable, filterable dashboard for browsing **80+ Claude Code subagents and skills** — organized by domain, model tier, and tags.

![VoltAgent Dashboard](https://img.shields.io/badge/agents-80%2B-00d4aa?style=flat-square&labelColor=080b0f)
![Domains](https://img.shields.io/badge/domains-8-0099ff?style=flat-square&labelColor=080b0f)
![License](https://img.shields.io/badge/license-MIT-a78bfa?style=flat-square&labelColor=080b0f)

## 🌐 Live Demo

> Deploy to GitHub Pages and your URL will be:
> `https://<your-username>.github.io/voltagent-dashboard/`

---

## ✨ Features

- **Instant search** — filter by agent name, description, or tags
- **Domain filters** — Dev, AI, Workflow, Content, Data, Ops, Marketing, Tools
- **Model badges** — Opus / Sonnet / Haiku at a glance
- **Detail modal** — full description + tags + one-click name copy
- **Zero dependencies** — pure HTML/CSS/JS, no build step required
- **Dark theme** — grid background, glow effects, smooth transitions

---

## 🗂️ Domains

| Domain | Description |
|--------|-------------|
| **Dev** | Frontend, backend, mobile, Swift, security, code review |
| **AI** | LLM architecture, prompt engineering, RAG, eval systems |
| **Workflow** | Planning, brainstorming, parallel agents, skill authoring |
| **Content** | Writing, humanizing, internal comms, resumes |
| **Data** | Data engineering, science, visualization, financial modeling |
| **Ops** | Cloud architecture, security compliance, risk management |
| **Marketing** | SEO, competitive ads, growth ideas |
| **Tools** | File organizer, image enhancer, Playwright, Figma, MCP |

---

## 🚀 Getting Started

### Option 1 — Open locally

Just open `index.html` in any browser. No server needed.

```bash
open index.html        # macOS
start index.html       # Windows
xdg-open index.html    # Linux
```

### Option 2 — GitHub Pages (live URL)

1. Push this repo to GitHub (see [Setup](#setup) below)
2. Go to **Settings → Pages**
3. Set source to **Deploy from branch → main → / (root)**
4. Save — your site will be live in ~60 seconds

---

## 📦 Setup

### Automated (recommended)

Run the included setup script — it handles everything:

```bash
chmod +x setup.sh
./setup.sh
```

The script will:
- Initialize a git repo
- Make the initial commit
- Prompt you for your GitHub username + repo name
- Create the GitHub repo via `gh` CLI (if installed)
- Push everything to `main`

### Manual

```bash
git init
git add .
git commit -m "Initial commit: VoltAgent subagent library"

# Create repo at github.com/new, then:
git remote add origin https://github.com/YOUR_USERNAME/voltagent-dashboard.git
git branch -M main
git push -u origin main
```

---

## 🧩 Adding Agents

All agents are defined in the `AGENTS` array inside `index.html`. Each entry looks like:

```js
{
  name: "my-agent",
  icon: "🤖",
  domain: "dev",        // dev | ai | workflow | content | data | ops | marketing | tools
  model: "sonnet",      // opus | sonnet | haiku
  desc: "What this agent does and when to use it.",
  tags: ["Tag1", "Tag2", "Tag3"]
}
```

Just add your entry to the array and refresh the page — the count and grid update automatically.

---

## 📁 File Structure

```
voltagent-dashboard/
├── index.html      # The entire app (self-contained)
├── README.md       # This file
├── setup.sh        # One-command GitHub setup script
└── .gitignore      # Standard ignores
```

---

## 🛠️ Tech Stack

- **Fonts**: Syne (headings) + DM Mono (body) via Google Fonts
- **Layout**: CSS Grid with auto-fill columns
- **Animations**: Pure CSS transitions + hover effects
- **JS**: Vanilla — no frameworks, no bundler

---

## 📄 License

MIT — use freely, modify as needed.

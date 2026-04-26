#!/usr/bin/env bash
# ──────────────────────────────────────────────
#  VoltAgent Dashboard — GitHub Setup Script
#  Run once to init, commit, and push to GitHub
# ──────────────────────────────────────────────

set -e

GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo ""
echo -e "${CYAN}⚡ VoltAgent Dashboard — GitHub Setup${NC}"
echo "──────────────────────────────────────"
echo ""

# ── 1. Git init ──────────────────────────────
if [ ! -d ".git" ]; then
  echo -e "${GREEN}▶ Initializing git repository...${NC}"
  git init
  git branch -M main
else
  echo -e "${YELLOW}✓ Git repo already initialized${NC}"
fi

# ── 2. Stage & commit ────────────────────────
echo -e "${GREEN}▶ Staging files...${NC}"
git add .

if git diff --cached --quiet; then
  echo -e "${YELLOW}✓ Nothing new to commit${NC}"
else
  echo -e "${GREEN}▶ Creating initial commit...${NC}"
  git commit -m "✨ Initial commit: VoltAgent subagent library dashboard"
fi

# ── 3. GitHub remote ─────────────────────────
echo ""
echo -e "${CYAN}GitHub Setup${NC}"
echo "──────────────"

# Check if remote already set
if git remote get-url origin &>/dev/null; then
  echo -e "${YELLOW}✓ Remote 'origin' already set: $(git remote get-url origin)${NC}"
  echo ""
  echo -e "${GREEN}▶ Pushing to GitHub...${NC}"
  git push -u origin main
  echo ""
  echo -e "${GREEN}✅ Done! Your repo is live.${NC}"
  REMOTE_URL=$(git remote get-url origin)
  REPO_PATH=$(echo "$REMOTE_URL" | sed 's/.*github\.com[:/]//' | sed 's/\.git//')
  echo -e "   🌐 Repo:  https://github.com/${REPO_PATH}"
  echo -e "   📄 File:  https://github.com/${REPO_PATH}/blob/main/index.html"
  echo ""
  echo -e "${CYAN}💡 To enable GitHub Pages:${NC}"
  echo "   Settings → Pages → Branch: main → / (root) → Save"
  echo -e "   Live URL: https://$(echo $REPO_PATH | cut -d/ -f1).github.io/$(echo $REPO_PATH | cut -d/ -f2)/"
  exit 0
fi

# Ask for GitHub username
read -p "$(echo -e ${CYAN})Your GitHub username: $(echo -e ${NC})" GH_USER
if [ -z "$GH_USER" ]; then
  echo -e "${RED}✗ Username required. Exiting.${NC}"
  exit 1
fi

# Ask for repo name
read -p "$(echo -e ${CYAN})Repo name [voltagent-dashboard]: $(echo -e ${NC})" REPO_NAME
REPO_NAME=${REPO_NAME:-voltagent-dashboard}

# Ask visibility
read -p "$(echo -e ${CYAN})Public or private? [public/private, default: public]: $(echo -e ${NC})" VISIBILITY
VISIBILITY=${VISIBILITY:-public}

echo ""

# ── 4. Create repo via gh CLI (if available) ─
if command -v gh &>/dev/null; then
  echo -e "${GREEN}▶ Creating GitHub repo via gh CLI...${NC}"
  gh repo create "$REPO_NAME" --"$VISIBILITY" --source=. --remote=origin --push
  echo ""
  echo -e "${GREEN}✅ Done! Your repo is live.${NC}"
  echo -e "   🌐 Repo:  https://github.com/${GH_USER}/${REPO_NAME}"
  echo -e "   📄 File:  https://github.com/${GH_USER}/${REPO_NAME}/blob/main/index.html"
else
  # ── 5. Manual fallback ───────────────────
  echo -e "${YELLOW}⚠  gh CLI not found — manual steps required:${NC}"
  echo ""
  echo -e "  1. Go to: ${CYAN}https://github.com/new${NC}"
  echo -e "  2. Repository name: ${CYAN}${REPO_NAME}${NC}"
  echo -e "  3. Set to: ${CYAN}${VISIBILITY}${NC}"
  echo -e "  4. Do NOT initialize with README (you already have one)"
  echo -e "  5. Click 'Create repository'"
  echo ""
  echo -e "  Then run these commands:"
  echo ""
  echo -e "${CYAN}  git remote add origin https://github.com/${GH_USER}/${REPO_NAME}.git"
  echo -e "  git push -u origin main${NC}"
  echo ""

  read -p "$(echo -e ${YELLOW})Press Enter once you've created the repo on GitHub...$(echo -e ${NC})"

  echo -e "${GREEN}▶ Adding remote and pushing...${NC}"
  git remote add origin "https://github.com/${GH_USER}/${REPO_NAME}.git"
  git push -u origin main
fi

# ── 6. GitHub Pages tip ──────────────────────
echo ""
echo -e "${CYAN}💡 Enable GitHub Pages for a live URL:${NC}"
echo "   Settings → Pages → Branch: main → / (root) → Save"
echo -e "   Live URL: ${CYAN}https://${GH_USER}.github.io/${REPO_NAME}/${NC}"
echo ""

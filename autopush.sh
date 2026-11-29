#!/bin/bash

# ==========================================
# RAJPUT INFO - AUTO GIT PUSH SCRIPT
# ==========================================

REPO_URL="https://github.com/dipakrajput55447-glitch/RajputInfox.git"
BRANCH="main"

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}[*] Starting Auto-Push for RajputInfox...${NC}"

# 1. Check if git is installed
if ! command -v git &> /dev/null; then
    echo -e "${RED}[!] Git is not installed. Installing...${NC}"
    pkg install git -y
fi

# 2. Check if git repo is initialized
if [ ! -d ".git" ]; then
    echo -e "${YELLOW}[*] Git repo not found. Initializing...${NC}"
    git init
    git branch -M $BRANCH
    git remote add origin $REPO_URL
else
    # Check if remote exists
    if ! git remote | grep -q origin; then
        echo -e "${YELLOW}[*] Remote 'origin' missing. Adding...${NC}"
        git remote add origin $REPO_URL
    else
        # Update remote URL just in case it was changed
        git remote set-url origin $REPO_URL
    fi
fi

# 3. Configure git user if not set
if [ -z "$(git config user.name)" ]; then
    echo -e "${YELLOW}[*] Setting git user config...${NC}"
    git config --global user.name "dipakrajput55447-glitch"
    git config --global user.email "dipakrajput55447@gmail.com"
    git config --global credential.helper store
fi

# 4. Stage all files
echo -e "${GREEN}[*] Staging files...${NC}"
git add .

# 5. Check if there are changes to commit
if git diff-index --quiet HEAD --; then
    echo -e "${RED}[-] No changes detected. Everything is up to date.${NC}"
    exit 0
fi

# 6. Commit changes
COMMIT_MSG="Auto-deploy: $(date '+%Y-%m-%d %H:%M:%S')"
echo -e "${GREEN}[*] Committing changes: $COMMIT_MSG${NC}"
git commit -m "$COMMIT_MSG"

# 7. Push to GitHub
echo -e "${GREEN}[*] Pushing to GitHub...${NC}"
git push -u origin $BRANCH

if [ $? -eq 0 ]; then
    echo -e "${GREEN}[+] SUCCESS! Code pushed to GitHub.${NC}"
else
    echo -e "${RED}[-] PUSH FAILED.${NC}"
    echo -e "${YELLOW}[!] If it asks for a password, you MUST use a GitHub Personal Access Token (PAT).${NC}"
    echo -e "${YELLOW}[!] Go to GitHub -> Settings -> Developer settings -> Personal access tokens -> Tokens (classic).${NC}"
fi

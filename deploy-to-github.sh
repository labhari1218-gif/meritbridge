#!/bin/bash
set -e
REPO_NAME="${1:-meritbridge}"
GITHUB_USER="Krishnasinventory"

echo "Initializing Git repo for https://${GITHUB_USER}.github.io/${REPO_NAME}/ ..."
git init
git add .
git commit -m "Deploy MeritBridge Dark & Light themes to GitHub Pages"
git branch -M main

if command -v gh >/dev/null 2>&1; then
  gh repo create "${GITHUB_USER}/${REPO_NAME}" --public --source=. --remote=origin --push
  gh api -X POST "repos/${GITHUB_USER}/${REPO_NAME}/pages" -f source[branch]=main -f source[path]=/ || true
else
  echo "Create an empty public repo named '${REPO_NAME}' on GitHub first, then pushing..."
  git remote remove origin 2>/dev/null || true
  git remote add origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
  git push -u origin main
fi

echo ""
echo "Done! Once GitHub Pages finishes building (~30s), share these links:"
echo "  Launcher:    https://${GITHUB_USER}.github.io/${REPO_NAME}/"
echo "  Dark Theme:  https://${GITHUB_USER}.github.io/${REPO_NAME}/dark-theme/"
echo "  Light Theme: https://${GITHUB_USER}.github.io/${REPO_NAME}/light-theme/"

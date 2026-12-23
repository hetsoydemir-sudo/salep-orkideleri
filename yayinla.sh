#!/bin/zsh -l
# GitHub Pages'e gönderir: https://hetsoydemir-sudo.github.io/salep-orkideleri/  Kullanım: ./yayinla.sh "not"
set -e
cd "$(dirname "$0")"
git add -A
git diff --cached --quiet && { echo "Değişiklik yok"; exit 0; }
git commit -q -m "${1:-Güncelleme}

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>"
git push -q -u origin main && echo "Gönderildi"

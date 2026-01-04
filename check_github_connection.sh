#!/bin/bash

echo "=== CursorとGitHubの接続状態を確認 ==="
echo ""

# Gitリポジトリの確認
if [ -d .git ]; then
    echo "✅ Gitリポジトリ: 初期化済み"
    git remote -v 2>/dev/null | grep -q . && echo "✅ GitHubリモート: 設定済み" || echo "❌ GitHubリモート: 未設定"
else
    echo "❌ Gitリポジトリ: 未初期化"
fi

echo ""

# Git設定の確認
if git config user.name >/dev/null 2>&1; then
    echo "✅ Gitユーザー名: $(git config user.name)"
else
    echo "❌ Gitユーザー名: 未設定"
fi

if git config user.email >/dev/null 2>&1; then
    echo "✅ Gitメール: $(git config user.email)"
else
    echo "❌ Gitメール: 未設定"
fi

echo ""

# SSH接続テスト
if ssh -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
    echo "✅ GitHub SSH接続: 成功"
elif ssh -T git@github.com 2>&1 | grep -q "Permission denied"; then
    echo "⚠️  GitHub SSH接続: 認証失敗"
else
    echo "❌ GitHub SSH接続: 未設定または失敗"
fi

echo ""
echo "=== 確認完了 ==="


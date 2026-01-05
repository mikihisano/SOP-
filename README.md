# SOP- Repository

このリポジトリはCursorとGitHubを連携したプロジェクトです。

## 接続状態

✅ CursorとGitHubの接続が完了しました！

- **GitHubリポジトリ**: https://github.com/mikihisano/SOP-
- **ローカルリポジトリ**: /Users/mikihisano/Cursor
- **認証方法**: Personal Access Token（キーチェーンに保存済み）

## 使い方

### ファイルをコミットしてプッシュ

```bash
git add .
git commit -m "コミットメッセージ"
git push
```

### 接続状態を確認

```bash
./check_github_connection.sh
```

## 参考資料

- `GITHUB_SETUP.md`: GitHub連携の基本的な手順
- `GITHUB_AUTH_SETUP.md`: Personal Access Tokenの設定方法


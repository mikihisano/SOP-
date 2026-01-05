# GitHub認証の設定方法

## 現在の状態
✅ Gitリポジトリ: 初期化済み
✅ GitHubリモート: 設定済み（https://github.com/mikihisano/SOP-.git）
✅ Gitユーザー情報: 設定済み
❌ GitHub認証: 未設定（プッシュ時に認証が必要）

## Personal Access Token（PAT）を設定する方法

### ステップ1: GitHubでPersonal Access Tokenを作成

1. GitHubにログイン: https://github.com
2. 右上のプロフィールアイコンをクリック → **Settings**
3. 左メニューの一番下 → **Developer settings**
4. 左メニュー → **Personal access tokens** → **Tokens (classic)**
5. **Generate new token** ボタンをクリック
6. 表示されるメニューから **Generate new token (classic)** をクリック
7. **次のページで** 以下を設定：
   - **Note**: このトークンの用途を識別するための名前（例: "Cursor Local Project", "Mac Book", "Local Development", "SOP- Repository" など）
     - 後で複数のトークンがある場合に識別しやすくするため、わかりやすい名前を付けましょう
   - **Expiration**: お好みの期間を選択（例: 90 days, または No expiration）
   - **Select scopes** セクション: 
     - ✅ **repo** のチェックボックスをクリック
       - これで自動的に全てのサブ項目（repo:status, repo_deployment, public_repo, repo:invite, security_events）もチェックされます
       - 「repo」の項目を見つけて、その左側のチェックボックスをクリックしてください
8. ページ下部の **Generate token** ボタン（緑色）をクリック
9. **重要**: 表示されたトークン（`ghp_`で始まる文字列）をコピーして保存してください（一度しか表示されません！）

**💡 補足:** スコープ（Select scopes）は、トークン生成ページで「Generate new token (classic)」をクリックした**次のページ**に表示されます。現在のページにはまだ表示されていません。

### ステップ2: トークンをMacのキーチェーンに保存

ターミナルで以下のコマンドを実行してください：

```bash
cd /Users/mikihisano/Cursor
git push -u origin main
```

プロンプトが表示されたら：
- **Username**: `mikihisano` を入力
- **Password**: GitHubのパスワードではなく、**作成したPersonal Access Token**を貼り付け

これで、キーチェーンに保存され、次回から自動的に認証されます。

### ステップ3: 接続確認

プッシュが成功したら、以下で確認できます：

```bash
./check_github_connection.sh
```

また、GitHubのリポジトリページ（https://github.com/mikihisano/SOP-）でファイルが表示されていることを確認してください。

## 代替方法: SSH キーを使用する場合

もしSSH キーを使いたい場合は、以下のコマンドで生成できます：

```bash
# SSH キーを生成
ssh-keygen -t ed25519 -C "miki.hisano@gmail.com"
# Enterキーを押してデフォルトの場所に保存
# パスフレーズを設定（推奨）または空白のままEnter

# 公開鍵をクリップボードにコピー
pbcopy < ~/.ssh/id_ed25519.pub

# GitHub → Settings → SSH and GPG keys → New SSH key
# クリップボードの内容を貼り付けて保存

# リモートURLをSSHに変更
git remote set-url origin git@github.com:mikihisano/SOP-.git
```

## トラブルシューティング

### 認証エラーが発生する場合
- Personal Access Tokenが正しいか確認
- トークンのスコープに「repo」が含まれているか確認
- トークンの有効期限が切れていないか確認

### キーチェーンから削除したい場合
```bash
# キーチェーンアクセスアプリで「github.com」を検索して削除
# または、以下のコマンドで削除
git credential-osxkeychain erase
host=github.com
protocol=https
# (Ctrl+Dで終了)
```


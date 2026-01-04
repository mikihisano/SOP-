# CursorとGitHubを連携する方法

## 方法1: CursorのUIからGitHubアカウントにサインイン（推奨）

1. Cursorを開く
2. 左下の歯車アイコン（設定）をクリック
3. 「Settings」または「設定」を選択
4. 左メニューから「Accounts」または「アカウント」を選択
5. 「Sign in with GitHub」をクリック
6. ブラウザが開くので、GitHubアカウントで認証
7. Cursorに戻ると、連携が完了します

これにより、以下が可能になります：
- GitHubリポジトリの直接クローン
- GitHub Copilotの使用（有料プランの場合）
- GitHub Issues、PRなどの統合

## 方法2: 既存のプロジェクトをGitHubリポジトリと接続

### ステップ1: GitHubでリポジトリを作成
1. GitHubにログイン
2. 右上の「+」→「New repository」をクリック
3. リポジトリ名を入力（例: `my-project`）
4. 「Create repository」をクリック

### ステップ2: ローカルプロジェクトをGitリポジトリとして初期化
ターミナルで以下のコマンドを実行：

```bash
cd /Users/mikihisano/Cursor
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/あなたのユーザー名/リポジトリ名.git
git push -u origin main
```

### ステップ3: GitHub認証情報の設定
初回プッシュ時に認証が求められます。以下のいずれかの方法で認証：

**Personal Access Token を使用する場合（推奨）:**
1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. 「Generate new token」をクリック
3. スコープで「repo」を選択
4. トークンをコピー
5. プッシュ時にパスワードの代わりにこのトークンを入力

**SSH キーを使用する場合:**
```bash
# SSH キーを生成（既にある場合はスキップ）
ssh-keygen -t ed25519 -C "your_email@example.com"

# SSH キーをクリップボードにコピー
pbcopy < ~/.ssh/id_ed25519.pub

# GitHub → Settings → SSH and GPG keys → New SSH key
# クリップボードの内容を貼り付けて保存

# リモートURLをSSHに変更
git remote set-url origin git@github.com:あなたのユーザー名/リポジトリ名.git
```

## 方法3: 既存のGitHubリポジトリをクローン

1. Cursorで `Cmd+Shift+P`（Mac）または `Ctrl+Shift+P`（Windows/Linux）を押す
2. 「Git: Clone」と入力して選択
3. GitHubリポジトリのURLを入力（例: `https://github.com/ユーザー名/リポジトリ名.git`）
4. クローン先のフォルダを選択

## トラブルシューティング

### Gitコマンドが使えない場合
Xcode Command Line Toolsをインストール：
```bash
xcode-select --install
```

### 認証エラーが発生する場合
- Personal Access Tokenが正しいか確認
- SSH キーが正しく設定されているか確認
- 2要素認証（2FA）を有効にしている場合は、Personal Access Tokenが必要です

## 便利な機能

CursorとGitHubを連携すると、以下の機能が使えます：
- ソース管理パネル（左側のGitアイコン）からコミット、プッシュ、プルが可能
- GitHub Copilotの提案（有料プランの場合）
- 統合されたGit操作UI


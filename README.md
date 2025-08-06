# Vibe Dev Container Setup (vdcs)

## English

### Overview
This repository provides a ready-to-use, cross-platform development environment using Docker.  
It includes:
- **Claude Code CLI**
- **Gemini CLI**
- Developer utilities: `curl`, `wget`, `git`, `unzip`, `zsh` + **Oh My Zsh**
- Build tools: `build-essential`, `python3`, `pip`, `htop`, `jq`, `fzf`

Run the container on **Mac**, **Windows**, or **Linux** with the same setup.

**Short name:** `vdcs` (Vibe Dev Container Setup)

### Requirements
- Docker installed on your system

### Quick Start
**Mac / Linux / WSL**
```bash
docker build -t vdcs https://github.com/Leaf47/vibe-dev-container-setup.git && docker run -it --rm -v $(pwd):/workspace vdcs
```

**Windows PowerShell**
```powershell
docker build -t vdcs https://github.com/Leaf47/vibe-dev-container-setup.git `
; docker run -it --rm -v ${PWD}:/workspace vdcs
```

### Optional Alias
**Mac / Linux / WSL**
```bash
echo 'alias vdcs-run="docker run -it --rm -v $(pwd):/workspace vdcs"' >> ~/.zshrc
source ~/.zshrc
```
Usage:
```bash
vdcs-run
```

**Windows PowerShell**
```powershell
Set-Alias vdcs-run "docker run -it --rm -v ${PWD}:/workspace vdcs"
```
Usage:
```powershell
vdcs-run
```

### Notes
- All your current directory files will be available inside `/workspace` in the container.
- On Mac (Apple Silicon), the Dockerfile automatically supports multi-architecture builds.

---

## 日本語

### 概要
このリポジトリは、Dockerを使ってすぐに利用可能なクロスプラットフォーム開発環境を提供します。  
含まれる内容:
- **Claude Code CLI**
- **Gemini CLI**
- 開発用ユーティリティ: `curl`, `wget`, `git`, `unzip`, `zsh` + **Oh My Zsh**
- ビルドツール: `build-essential`, `python3`, `pip`, `htop`, `jq`, `fzf`

**略称:** `vdcs` (Vibe Dev Container Setup)

**Mac**, **Windows**, **Linux**で同じ環境を再現可能です。

### 必要条件
- Dockerがインストールされていること

### クイックスタート
**Mac / Linux / WSL**
```bash
docker build -t vdcs https://github.com/Leaf47/vibe-dev-container-setup.git && docker run -it --rm -v $(pwd):/workspace vdcs
```

**Windows PowerShell**
```powershell
docker build -t vdcs https://github.com/Leaf47/vibe-dev-container-setup.git `
; docker run -it --rm -v ${PWD}:/workspace vdcs
```

### エイリアス設定（省略形コマンド）
**Mac / Linux / WSL**
```bash
echo 'alias vdcs-run="docker run -it --rm -v $(pwd):/workspace vdcs"' >> ~/.zshrc
source ~/.zshrc
```
使い方:
```bash
vdcs-run
```

**Windows PowerShell**
```powershell
Set-Alias vdcs-run "docker run -it --rm -v ${PWD}:/workspace vdcs"
```
使い方:
```powershell
vdcs-run
```

### 補足
- 現在のディレクトリのファイルは、コンテナ内の`/workspace`にマウントされます。
- Mac（Apple Silicon）では、Dockerfileが自動的にマルチアーキテクチャビルドに対応しています。

---

## For Developers (開発者向け)

### Initial GitHub Push Instructions
1. 解凍したフォルダに移動:
   ```bash
   cd /path/to/vibe-dev-container-setup
   ```
2. Gitを初期化:
   ```bash
   git init
   ```
3. GitHubで新しいリポジトリを作成（名前: `vibe-dev-container-setup`）  
   - プライベート設定も可能
4. リモートを追加:
   ```bash
   git remote add origin https://github.com/Leaf47/vibe-dev-container-setup.git
   ```
5. ファイルを追加してコミット:
   ```bash
   git add .
   git commit -m "Initial commit: Dockerfile and README for vdcs"
   ```
6. mainブランチに切り替えてpush:
   ```bash
   git branch -M main
   git push -u origin main
   ```

> プライベートリポジトリの場合、アクセスする人はGitHubのコラボレーターとして招待してください。

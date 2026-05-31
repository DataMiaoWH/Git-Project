# Git & GitHub 完整入门教程（Mac 版）

> 适用环境：macOS + VS Code · 当前版本：2.39.5 (Apple Git-154) · 最新版本：2.53.0

---

## 目录

1. [Git 是什么？](#一git-是什么)
2. [升级 Git 到最新版本](#二升级-git-到最新版本)
3. [Git 初始化配置](#三git-初始化配置)
4. [Git 核心概念](#四git-核心概念)
5. [本地仓库基础操作](#五本地仓库基础操作)
6. [分支管理](#六分支管理)
7. [GitHub 注册与配置](#七github-注册与配置)
8. [SSH 免密登录配置](#八ssh-免密登录配置)
9. [本地仓库推送到 GitHub](#九本地仓库推送到-github)
10. [克隆远程仓库](#十克隆远程仓库)
11. [多人协作工作流](#十一多人协作工作流)
12. [常用命令速查表](#十二常用命令速查表)
13. [常见问题排查](#十三常见问题排查)

---

## 一、Git 是什么？

Git 是一个**分布式版本控制系统**，可以记录文件的每一次变更历史，支持多人协作开发。

| 概念 | 说明 |
|------|------|
| **版本控制** | 就像游戏存档，可以随时回到任意历史状态 |
| **分布式** | 每个人本地都有完整的历史记录，不依赖中心服务器 |
| **GitHub** | 基于 Git 的代码托管平台，是 Git 的「云端仓库」 |

**Git vs GitHub 的关系：**
- Git = 工具（本地）
- GitHub = 平台（云端）

---

## 二、升级 Git 到最新版本

你当前的版本是 `2.39.5 (Apple Git-154)`，这是 macOS 系统自带版本，**推荐通过 Homebrew 安装独立版 Git（目前最新为 2.53.0）**。

### 第一步：安装 Homebrew（如果尚未安装）

打开 VS Code 终端（Terminal），粘贴以下命令：

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

安装完成后，验证：

```bash
brew --version
# 输出例如：Homebrew 4.x.x
```

> ⚠️ 如果国内网络访问慢，可以将脚本地址替换为镜像源版本（搜索「Homebrew 国内镜像安装」）。

### 第二步：通过 Homebrew 安装/升级 Git

```bash
# 如果已有 Homebrew，先更新
brew update

# 安装最新 Git
brew install git
```

### 第三步：让终端使用 Homebrew 的 Git（而非系统自带的）

安装完后需要配置 PATH，让新版 Git 优先被调用：

```bash
# 查看 Homebrew Git 的路径
which git
# 应输出：/opt/homebrew/bin/git（M系列芯片）或 /usr/local/bin/git（Intel）
```

如果输出仍是 `/usr/bin/git`（系统版），请编辑 Shell 配置文件：

```bash
# 如果你用的是 zsh（macOS 默认）
echo 'export PATH="/opt/homebrew/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

### 第四步：验证升级成功

```bash
git --version
# 输出：git version 2.53.0（或更新版本）
```

---

## 三、Git 初始化配置

首次使用 Git 必须配置用户名和邮箱，这些信息会附在每次提交记录上。

```bash
# 设置用户名（填写你自己的名字）
git config --global user.name "Your Name"

# 设置邮箱（建议和 GitHub 注册邮箱一致）
git config --global user.email "yourname@example.com"

# 设置默认分支名为 main（与 GitHub 保持一致）
git config --global init.defaultBranch main

# 设置默认编辑器为 VS Code（推荐）
git config --global core.editor "code --wait"

# 查看所有配置
git config --list
```

---

## 四、Git 核心概念

在开始操作之前，先理解这几个关键概念：

```
┌─────────────────────────────────────────────────────┐
│  工作区          暂存区           本地仓库      远程仓库  │
│ (Working Dir) → (Staging Area) → (Repository) → (GitHub)│
│                                                     │
│   你的文件  →  git add  →  git commit  →  git push  │
│                                                     │
│   ←  git checkout/restore  ←  git reset             │
│                    ←  git pull / git fetch           │
└─────────────────────────────────────────────────────┘
```

| 区域 | 说明 |
|------|------|
| **工作区** | 你实际编辑的文件夹 |
| **暂存区** | 准备提交的文件的临时区域（`git add` 后到这里） |
| **本地仓库** | 保存在本地的完整历史记录（`git commit` 后到这里） |
| **远程仓库** | GitHub 上的云端仓库（`git push` 后到这里） |

---

## 五、本地仓库基础操作

### 5.1 初始化仓库

```bash
# 进入你的项目文件夹
cd ~/Desktop/my-project

# 初始化 Git 仓库（会创建隐藏的 .git 文件夹）
git init
```

### 5.2 查看状态

```bash
git status
```

输出说明：
- `Untracked files`：新文件，Git 还没有跟踪
- `Changes not staged`：已跟踪的文件被修改，但未暂存
- `Changes to be committed`：已暂存，等待提交

### 5.3 添加文件到暂存区

```bash
# 添加单个文件
git add index.html

# 添加所有修改的文件
git add .

# 添加指定类型的文件
git add *.js
```

### 5.4 提交到本地仓库

```bash
# 提交并写提交说明（必填，要有意义）
git commit -m "feat: 添加首页 HTML 结构"

# 修改上一次提交信息（还未推送时）
git commit --amend -m "新的提交说明"
```

> 💡 **提交说明规范（推荐）：**
> - `feat:` 新功能
> - `fix:` 修复 Bug
> - `docs:` 修改文档
> - `style:` 代码格式调整
> - `refactor:` 代码重构

### 5.5 查看提交历史

```bash
# 完整日志
git log

# 简洁单行日志
git log --oneline

# 图形化显示分支
git log --oneline --graph --all
```

### 5.6 查看文件改动

```bash
# 查看工作区与暂存区的差异
git diff

# 查看暂存区与上次提交的差异
git diff --staged

# 查看某次提交的改动
git show <commit-id>
```

### 5.7 撤销与回退

```bash
# 撤销工作区的修改（未 add 的改动）
git restore <文件名>
git restore .  # 撤销所有

# 撤销暂存（将文件从暂存区移回工作区）
git restore --staged <文件名>

# 回退到某个历史版本（保留工作区改动）
git reset --soft <commit-id>

# 回退到某个历史版本（丢弃所有改动，谨慎！）
git reset --hard <commit-id>

# 查看 commit-id：用 git log --oneline 获取
```

### 5.8 忽略文件（.gitignore）

在项目根目录创建 `.gitignore` 文件，写入不需要跟踪的文件规则：

```
# macOS 系统文件
.DS_Store

# Node.js 依赖包
node_modules/

# 环境变量（含密钥，切勿上传！）
.env
.env.local

# Python 缓存
__pycache__/
*.pyc

# 编译产物
dist/
build/
```

---

## 六、分支管理

分支允许你在不影响主线的情况下开发新功能。

```
main   ●────●────●─────────────●  (合并回来)
              \               /
feature        ●────●────●───●   (新功能分支)
```

### 6.1 创建与切换分支

```bash
# 查看所有分支（* 号表示当前分支）
git branch

# 创建新分支
git branch feature/login

# 切换到分支
git switch feature/login

# 创建并立即切换（推荐写法）
git switch -c feature/login
```

### 6.2 合并分支

```bash
# 先切换回目标分支（通常是 main）
git switch main

# 将 feature/login 合并进来
git merge feature/login

# 合并后删除已完成的分支
git branch -d feature/login
```

### 6.3 处理合并冲突

当两个分支修改了同一文件的同一位置，合并时会产生冲突：

```
<<<<<<< HEAD
这是 main 分支的内容
=======
这是 feature 分支的内容
>>>>>>> feature/login
```

**解决步骤：**
1. 打开冲突文件，手动选择保留哪部分内容
2. 删除 `<<<<<<<`、`=======`、`>>>>>>>` 标记行
3. 保存文件，然后：

```bash
git add .
git commit -m "fix: 解决合并冲突"
```

---

## 七、GitHub 注册与配置

1. 访问 [https://github.com](https://github.com)，注册账号（邮箱建议与 Git 配置一致）
2. 注册完成后，点击右上角头像 → Settings → 配置个人信息

### 创建远程仓库

1. 点击右上角 **+** → **New repository**
2. 填写仓库名称（如 `my-project`）
3. 选择 Public（公开）或 Private（私有）
4. **不要勾选** `Initialize this repository with a README`（本地已有项目时）
5. 点击 **Create repository**

---

## 八、SSH 免密登录配置

SSH 方式比 HTTPS 更安全，且无需每次输入密码。

### 第一步：生成 SSH 密钥对

```bash
# 生成 ED25519 密钥（推荐，更安全）
ssh-keygen -t ed25519 -C "yourname@example.com"

# 一路按回车（使用默认路径，可选设置密码短语）
```

生成后会在 `~/.ssh/` 目录下产生两个文件：
- `id_ed25519`：**私钥**（绝对不能泄露！）
- `id_ed25519.pub`：**公钥**（上传到 GitHub）

### 第二步：将公钥添加到 GitHub

```bash
# 查看公钥内容并复制
cat ~/.ssh/id_ed25519.pub
```

然后：
1. 打开 GitHub → Settings → **SSH and GPG keys**
2. 点击 **New SSH key**
3. Title 随便填（如 `MacBook Pro`）
4. Key 处粘贴刚才复制的公钥内容
5. 点击 **Add SSH key**

### 第三步：测试连接

```bash
ssh -T git@github.com
# 成功输出：Hi yourname! You've successfully authenticated...
```

---

## 九、本地仓库推送到 GitHub

当你本地已有项目，想推送到 GitHub 时：

```bash
# 1. 关联远程仓库（SSH 方式，推荐）
git remote add origin git@github.com:你的用户名/仓库名.git

# 2. 查看远程仓库地址（验证是否关联成功）
git remote -v

# 3. 第一次推送（-u 设置默认上游分支，之后只需 git push）
git push -u origin main

# 之后每次提交后，直接推送
git push
```

---

## 十、克隆远程仓库

当你想把 GitHub 上的项目拉取到本地时：

```bash
# SSH 方式克隆（已配置 SSH 时用这个）
git clone git@github.com:用户名/仓库名.git

# HTTPS 方式克隆（未配置 SSH 时用这个）
git clone https://github.com/用户名/仓库名.git

# 克隆到指定文件夹名
git clone git@github.com:用户名/仓库名.git my-folder
```

---

## 十一、多人协作工作流

### 标准协作流程

```bash
# 1. 从远程拉取最新代码
git pull origin main

# 2. 创建功能分支
git switch -c feature/new-feature

# 3. 开发功能，完成后提交
git add .
git commit -m "feat: 完成新功能"

# 4. 推送分支到远程
git push origin feature/new-feature

# 5. 在 GitHub 上提交 Pull Request（PR），等待代码审查

# 6. PR 被合并后，同步主分支
git switch main
git pull origin main

# 7. 删除已合并的本地分支
git branch -d feature/new-feature
```

### 获取远程更新（fetch vs pull）

```bash
# fetch：只下载不合并，可以先看看改了什么
git fetch origin
git log origin/main --oneline

# pull = fetch + merge，直接合并到当前分支
git pull origin main
```

---

## 十二、常用命令速查表

### 仓库操作

| 命令 | 说明 |
|------|------|
| `git init` | 初始化本地仓库 |
| `git clone <url>` | 克隆远程仓库 |
| `git remote add origin <url>` | 关联远程仓库 |
| `git remote -v` | 查看远程仓库地址 |

### 基础操作

| 命令 | 说明 |
|------|------|
| `git status` | 查看文件状态 |
| `git add .` | 暂存所有改动 |
| `git commit -m "说明"` | 提交到本地仓库 |
| `git log --oneline` | 查看简洁提交历史 |
| `git diff` | 查看未暂存的改动 |

### 分支操作

| 命令 | 说明 |
|------|------|
| `git branch` | 查看本地分支 |
| `git branch -a` | 查看所有分支（含远程） |
| `git switch -c <分支名>` | 创建并切换分支 |
| `git merge <分支名>` | 合并分支 |
| `git branch -d <分支名>` | 删除本地分支 |

### 远程同步

| 命令 | 说明 |
|------|------|
| `git push` | 推送到远程 |
| `git pull` | 拉取并合并远程 |
| `git fetch` | 拉取不合并 |
| `git push origin --delete <分支名>` | 删除远程分支 |

### 撤销操作

| 命令 | 说明 |
|------|------|
| `git restore <文件>` | 撤销工作区修改 |
| `git restore --staged <文件>` | 撤销暂存 |
| `git reset --soft HEAD~1` | 撤销最近一次提交（保留改动） |
| `git reset --hard HEAD~1` | 撤销最近一次提交（丢弃改动）|
| `git revert <commit-id>` | 创建一个新提交来撤销指定提交 |

---

## 十三、常见问题排查

### Q1：push 时报错 `rejected`

```bash
# 原因：远程有别人的新提交，需要先 pull
git pull origin main
# 解决冲突后再 push
git push
```

### Q2：修改了错误的分支

```bash
# 把当前工作区的改动暂存起来
git stash

# 切换到正确的分支
git switch correct-branch

# 取出暂存的改动
git stash pop
```

### Q3：想撤销已经 push 的提交

```bash
# 推荐用 revert（安全，不改变历史）
git revert <commit-id>
git push

# 不推荐用 reset --hard（改写历史，会影响其他人）
```

### Q4：`git pull` 时出现冲突

```bash
# 1. 查看冲突文件
git status

# 2. 手动解决冲突（编辑文件，删除冲突标记）

# 3. 标记冲突已解决
git add .
git commit -m "fix: 解决拉取冲突"
```

### Q5：如何查看某个文件是谁改的

```bash
git blame <文件名>
# 每一行都会显示是谁、在哪次提交中修改的
```

---

## 附录：推荐工具

| 工具 | 说明 |
|------|------|
| **VS Code 内置 Git** | 左侧源代码管理面板，可视化操作 |
| **GitHub Desktop** | 图形界面客户端，适合不熟悉命令行的新手 |
| **GitLens（VS Code 插件）** | 增强 VS Code 的 Git 功能，强烈推荐 |
| **Oh My Zsh + git 插件** | 终端 Git 命令自动补全 + 别名 |

---

*文档版本：2026 年 5 月 · 基于 Git 2.53.0 / GitHub 现行界面整理*

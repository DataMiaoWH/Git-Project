#!/bin/bash
# ============================================================
#  Git 常用命令速查手册（Mac 版）
#  适用版本：Git 2.49.0+
# ============================================================


# ────────────────────────────────────────────────────────────
# 一、安装 & 升级 Git
# ────────────────────────────────────────────────────────────

# 安装 Homebrew（如未安装）
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 安装 Git
brew install git

# 升级 Git
brew update && brew upgrade git

# 让终端优先使用 Homebrew 的 Git（写入配置后重启终端）
echo 'export PATH="/opt/homebrew/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

# 验证版本
git --version


# ────────────────────────────────────────────────────────────
# 二、初始化配置（只需配置一次）
# ────────────────────────────────────────────────────────────

git config --global user.name "你的名字"
git config --global user.email "你的邮箱@example.com"
git config --global init.defaultBranch main          # 默认分支名设为 main
git config --global core.editor "code --wait"        # 默认编辑器设为 VS Code

# 查看所有配置
git config --list


# ────────────────────────────────────────────────────────────
# 三、SSH 免密配置（连接 GitHub）
# ────────────────────────────────────────────────────────────

# 生成 SSH 密钥（一路回车即可）
ssh-keygen -t ed25519 -C "你的邮箱@example.com"

# 查看公钥（复制后粘贴到 GitHub → Settings → SSH keys）
cat ~/.ssh/id_ed25519.pub

# 测试 SSH 连接是否成功
ssh -T git@github.com
# 成功提示：Hi 用户名! You've successfully authenticated...


# ────────────────────────────────────────────────────────────
# 四、本地仓库操作
# ────────────────────────────────────────────────────────────

# 初始化新仓库
git init

# 查看文件状态
git status

# 查看具体改动内容
git diff                        # 工作区 vs 暂存区
git diff --staged               # 暂存区 vs 上次提交

# 添加到暂存区
git add .                       # 添加所有文件
git add hello.py                # 添加单个文件
git add *.py                    # 添加所有 .py 文件
git add src/                    # 添加整个文件夹

# 从暂存区撤回（改动保留）
git restore --staged hello.py   # 撤回单个文件
git restore --staged .          # 撤回所有

# 丢弃工作区改动（改动不保留，谨慎！）
git restore hello.py            # 撤销单个文件的改动
git restore .                   # 撤销所有改动

# 提交到本地仓库
git commit -m "feat: 提交说明"

# 修改最近一次提交信息（未 push 时）
git commit --amend -m "新的提交说明"


# ────────────────────────────────────────────────────────────
# 五、查看历史记录
# ────────────────────────────────────────────────────────────

git log                         # 完整日志
git log --oneline               # 简洁单行
git log --oneline --graph --all # 图形化显示所有分支
git show <commit-id>            # 查看某次提交的改动
git blame hello.py              # 查看文件每行是谁改的


# ────────────────────────────────────────────────────────────
# 六、版本回退
# ────────────────────────────────────────────────────────────

# 查看所有操作记录（包括已回退的）
git reflog

# 软回退：撤销 commit，改动退回暂存区
git reset --soft HEAD~1         # 撤销最近 1 次提交
git reset --soft <commit-id>    # 回退到指定版本

# 硬回退：撤销 commit，改动直接丢弃（谨慎！）
git reset --hard HEAD~1
git reset --hard <commit-id>

# 安全回退：创建新 commit 来撤销（已 push 时推荐用这个）
git revert <commit-id>


# ────────────────────────────────────────────────────────────
# 七、分支管理
# ────────────────────────────────────────────────────────────

git branch                      # 查看本地分支
git branch -a                   # 查看所有分支（含远程）

git switch -c feature/login     # 创建并切换到新分支
git switch main                 # 切换回 main 分支

git merge feature/login         # 将 feature/login 合并到当前分支
git branch -d feature/login     # 删除已合并的本地分支
git branch -D feature/login     # 强制删除（未合并也删）

# 暂存当前改动（临时切换分支时用）
git stash                       # 暂存
git stash pop                   # 取出并删除暂存
git stash list                  # 查看所有暂存


# ────────────────────────────────────────────────────────────
# 八、连接 & 同步远程仓库（GitHub）
# ────────────────────────────────────────────────────────────

# 关联远程仓库
git remote add origin git@github.com:用户名/仓库名.git

# 查看远程仓库地址
git remote -v

# 修改远程仓库地址
git remote set-url origin git@github.com:用户名/新仓库名.git

# 第一次推送（设置默认上游分支）
git push -u origin main

# 之后每次推送
git push

# 推送指定分支到远程
git push origin feature/login

# 删除远程分支
git push origin --delete feature/login

# 拉取远程更新并合并
git pull

# 只下载不合并（可以先看看再决定）
git fetch origin
git log origin/main --oneline   # 看看远程有什么新内容

# 克隆远程仓库到本地
git clone git@github.com:用户名/仓库名.git
git clone git@github.com:用户名/仓库名.git 指定文件夹名


# ────────────────────────────────────────────────────────────
# 九、标准工作流（日常使用）
# ────────────────────────────────────────────────────────────

# 开始新功能
git pull                            # 先拉取最新代码
git switch -c feature/new-feature   # 创建功能分支

# 开发中...
git add .
git commit -m "feat: 完成 xxx 功能"

# 推送功能分支到 GitHub，提 PR
git push origin feature/new-feature

# PR 合并后，同步主分支并清理
git switch main
git pull
git branch -d feature/new-feature


# ────────────────────────────────────────────────────────────
# 十、仓库维护
# ────────────────────────────────────────────────────────────

# 清理压缩本地仓库（.git 文件夹变大时运行）
git gc

# 查看仓库占用大小
git count-objects -vH

# 查看 .git 文件夹大小
du -sh .git


# ────────────────────────────────────────────────────────────
# 十一、常用 .gitignore 模板
# ────────────────────────────────────────────────────────────

# 以下内容写入项目根目录的 .gitignore 文件

# ── macOS ──
.DS_Store
.AppleDouble
.LSOverride

# ── 编辑器 ──
.vscode/
.idea/
*.swp
*.swo

# ── Python ──
__pycache__/
*.py[cod]
*.pyo
.env
.venv/
venv/
*.egg-info/
dist/
build/

# ── Node.js ──
node_modules/
npm-debug.log
yarn-error.log
.next/

# ── 图片 & 媒体（按需添加）──
*.png
*.jpg
*.mp4

# ── 敏感文件（必须忽略！）──
.env
.env.local
.env.production
config.secret
secrets.json

# ── 数据 & 模型文件（体积大）──
*.csv
*.xlsx
*.pt
*.pth
*.ckpt
data/
datasets/

# ── 日志 ──
*.log
logs/


# ────────────────────────────────────────────────────────────
# 提交说明规范（Commit Message）
# ────────────────────────────────────────────────────────────

# feat:     新功能
# fix:      修复 Bug
# docs:     文档改动
# style:    代码格式（不影响功能）
# refactor: 代码重构
# test:     添加测试
# chore:    构建/工具相关

# 示例：
# git commit -m "feat: 添加用户登录功能"
# git commit -m "fix: 修复首页崩溃问题"
# git commit -m "docs: 更新 README 安装说明"

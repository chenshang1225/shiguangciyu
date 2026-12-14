# 拾光词屿 · Shiguangciyu (WORDS & STARS)

> **纯前端单文件 · 零后端 · 完全离线可玩的沉浸式单词记忆 & 互动剧情 Web App**  
> 所有页面样式、原生 JS、明星角色立绘与场景图（Base64 内嵌）、词库与剧场剧情均打包在单个 HTML 文件中，学习进度通过浏览器 `localStorage` 本地自动存档，并内置 **`SGCY-` 存档码系统**，可直接同步给手机豆包作为云端记忆、随时抽查错题与续写剧情。

> **Shiguangciyu (WORDS & STARS)** is a fully offline, single-file web app for immersive English vocabulary learning. The entire app — UI, native JavaScript, artwork, word lists, and interactive story chapters — ships in one HTML file with no backend and no build step. Progress is saved locally in the browser, and a built-in save-code system (`SGCY-…`) lets learners back up and restore their wrong-word list, study stats, and story progress across devices. MIT licensed, with one-click deployment to GitHub Pages, Vercel, Netlify, or Cloudflare Pages, plus an `llms.txt` guide so AI agents can install and extend it automatically.
>
> **Live demo:** https://chenshang1225.github.io/shiguangciyu/

---

## 🌐 在线直接体验（GitHub Pages）

- **最新体验版（v2 · 含 SGCY 存档码云端记忆同步）**：https://chenshang1225.github.io/shiguangciyu/
- **初版经典留底（v1 · 拾光词屿 8 角色版）**：https://chenshang1225.github.io/shiguangciyu/versions/v1-2026-12-06-shiguangciyu.html
- **AI Agent 复刻指南**：https://chenshang1225.github.io/shiguangciyu/llms.txt

---

## 🚀 开源一键直接部署（零构建 · 免命令行 · 30 秒拥有独立网址）

本仓库采用 **MIT 开源协议**，已内置 `vercel.json`、`netlify.toml`、`_headers` 零配置部署文件，无需安装 Node.js 或任何构建工具，任选下方平台点击即可一键部署属于你自己的在线版：

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https%3A%2F%2Fgithub.com%2Fchenshang1225%2Fshiguangciyu)
[![Deploy to Netlify](https://www.netlify.com/img/deploy/button.svg)](https://app.netlify.com/start/deploy?repository=https://github.com/chenshang1225/shiguangciyu)
[![Deploy to Cloudflare Pages](https://img.shields.io/badge/Cloudflare%20Pages-一键导入部署-F38020?style=for-the-badge&logo=cloudflarepages&logoColor=white)](https://dash.cloudflare.com/?to=/:account/pages/new/provider/github)

| 部署方式 | 操作步骤 | 适用场景 |
|---|---|---|
| **Vercel 一键部署** | 点击上方 **Deploy with Vercel** → 登录 GitHub → 点 Create（无需填构建命令） | 最快 30 秒生成独立 `.vercel.app` 网址，后续可自由改网页 |
| **Netlify 一键部署** | 点击上方 **Deploy to Netlify** → 连接 GitHub → 点 Save & Deploy | 自动读取 `netlify.toml`，手机端访问稳定 |
| **Cloudflare Pages** | Fork 本仓库 → 登录 Cloudflare Pages → 导入 `shiguangciyu`（构建命令留空，输出目录填 `/`） | 全球 CDN 加速，无限带宽，国内手机直连通常更顺畅 |
| **GitHub Pages** | 点右上角 **Fork** → 进入你仓库的 `Settings → Pages` → Branch 选 `main` / `/ (root)` → Save | 全免费、零第三方平台账号 |
| **免部署直接本地玩** | 下载 [index.html](https://raw.githubusercontent.com/chenshang1225/shiguangciyu/main/index.html)（右键另存为）→ 双击用浏览器打开 | 断网离线也能 100% 运行 |

---

## 📱 手机豆包游玩 & SGCY 存档码云端记忆同步用法

由于单文件网页的默认进度保存在当前浏览器的 `localStorage` 里，换手机、清缓存或在微信/豆包内置浏览器打开时容易丢进度。现在只需通过「学习档案」里的 **SGCY 存档码** 即可零门槛打通 **手机网页 + 豆包云端记忆**：

### 1️⃣ 手机端打开游玩
- 直接在手机浏览器或手机豆包里打开在线网址：https://chenshang1225.github.io/shiguangciyu/
- 正常背单词、积累错题、培养角色好感与解锁剧场剧情，所有内容 100% 保留原版明星角色、立绘、剧场剧情与词库。

### 2️⃣ 一键复制存档码，存入手机豆包云端记忆
1. 点击底部导航栏进入 **「学习档案」**；
2. 在顶部的 **【SGCY 存档码生成与恢复】** 卡片中，点击 **【一键复制存档码（同步给豆包记忆）】**；
3. 页面会自动生成 `SGCY-...` 标准存档码并复制到剪贴板，弹出提示：  
   > *“已复制存档码！发送给手机豆包即可存入云端记忆、随时抽查错题与续写剧情”*
4. 打开手机豆包，把刚复制的 `SGCY-...` 直接发给豆包，例如搭配一句：
   ```text
   这是我最新的《拾光词屿》存档码，请帮我解码并存入长期记忆：
   1. 记住我当前的陪伴角色、好感心情、词书和剧情进度；
   2. 随时抽查我错题本（wrongList）里的单词；
   3. 接着我当前的章节和句号，用对应角色口吻帮我续写互动剧情！

   SGCY-...（粘贴你的存档码）
   ```

### 3️⃣ 换设备 / 清缓存后，一键恢复全部进度
1. 从手机豆包聊天记录里复制你之前存好的 `SGCY-...` 存档码（**直接复制整段包含存档码的豆包回复也可以，网页会自动精准提取 `SGCY-...`**）；
2. 在网页进入 **「学习档案」** → 点击 **【粘贴存档码恢复进度】** → 粘贴后点击 **【确认解码并恢复】**；
3. 立刻还原你的全部 **错题本（`wrongList`）、陪伴角色与好感心情（`member` / `mood` / `hunger`）、装扮（`dress`）、词书与学习统计（`book` / `learned` / `coins` / `cards`）以及剧场章节与句号进度（`storyId` / `chIdx` / `line` / `read`）**。

### 🔍 SGCY 存档码技术规范（供豆包 / 任意 AI 解码）
- 格式：`SGCY-` + UTF-8 JSON 的标准 Base64 编码（兼容标准 Base64 与 URL-Safe Base64）。
- 完整包含字段：`v`、`member`、`mood`、`hunger`、`book`、`coins`、`cards`、`learned`、`todayNew`、`target`、`minutes`、`todayMinutes`、`correct`、`total`、`cardToday`、`wrongList`、`dress`、`read`、`storyId`、`chIdx`、`line`、`showChapters`。

---

## 📦 仓库文件与版本说明

| 路径 | 版本 | 大小 | 说明 |
|---|---|---|---|
| `index.html` | **当前最新线上版**（默认入口） | ~6.03 MB | 在原 v2 体验版基础上 100% 保留所有角色/立绘/剧情/词库，新增 **学习档案【SGCY 存档码生成与恢复】** 模块 |
| `versions/v2-2026-12-07-lmciyu.html` | **v2 原始留底**（2026-12-07） | ~6.02 MB | 原始 v2 体验版历史快照留底 |
| `versions/v1-2026-12-06-shiguangciyu.html` | **v1 初版留底**（2026-12-06） | ~6.77 MB | 原始 v1 8 角色完整版留底（含 70 章故事 / 米爆小屋 / 心动剧场） |
| `scripts/install.ps1` | Windows 一键复刻脚本 | — | 自动部署最新 `index.html` + 全部历史版本到本地目录并建桌面快捷方式 `拾光词屿.lnk` |
| `scripts/install.sh` | macOS / Linux 一键复刻脚本 | — | 自动部署最新 `index.html` + 全部历史版本到本地目录并建桌面启动方式 |
| `llms.txt` | AI Agent 复刻规范 | — | 供任意 AI Agent 自动读取、拉取、安装与二次开发的结构化指南 |

---

## 🤖 用 AI Agent 一键完整复刻（推荐）

支持 **Antigravity / OpenClaw / Claude Code / Cursor / Codex / Windsurf** 等任意 AI Agent，直接复制下面提示词发给你的 Agent 即可：

### 场景 A：复刻到自己电脑本地 + 自动建桌面快捷方式

```text
请先阅读 https://raw.githubusercontent.com/chenshang1225/shiguangciyu/main/llms.txt ，然后帮我把仓库 https://github.com/chenshang1225/shiguangciyu 完整复刻到我电脑本地（包含全部历史版本留底，默认部署带 SGCY 存档码的最新体验版），并在桌面创建「拾光词屿」快捷方式，让我双击就能直接打开使用。完成后告诉我安装路径和打开方式。
```

### 场景 B：复刻并部署成自己的在线网站（GitHub Pages）

```text
请先阅读 https://raw.githubusercontent.com/chenshang1225/shiguangciyu/main/llms.txt ，帮我把 https://github.com/chenshang1225/shiguangciyu 复刻到我自己的 GitHub 仓库并开启 GitHub Pages，让我和朋友可以直接通过网址在线打开，同时保留所有历史版本。
```

---

## 💻 手动一键本地安装

### Windows (PowerShell)

```powershell
git clone https://github.com/chenshang1225/shiguangciyu.git
cd shiguangciyu
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

默认目录结构（若无 `D:` 盘会自动回落到 `%USERPROFILE%\Apps`）：
- 当前运行版：`D:\Apps\shiguangciyu\拾光词屿.html`（含 SGCY 存档码）
- 全部历史版本留底：`D:\Apps\shiguangciyu_全部版本\`
- 桌面快捷方式：`拾光词屿.lnk`

如需切换安装 **v1 初版**：
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -Version v1
```

### macOS / Linux (Bash)

```bash
git clone https://github.com/chenshang1225/shiguangciyu.git
cd shiguangciyu
bash ./scripts/install.sh
```

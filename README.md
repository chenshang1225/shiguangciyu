# 拾光词屿 · Shiguangciyu (WORDS & STARS)

> **纯前端单文件 · 零后端 · 完全离线可玩的沉浸式单词记忆 & 互动剧情 Web App**  
> 所有页面样式、原生 JS、立绘场景图（Base64 内嵌）、词库与剧情均打包在单个 HTML 文件中，学习进度通过浏览器 `localStorage` 本地自动存档，双击即可运行。

---

## 🌐 在线直接体验（GitHub Pages）

- **最新体验版（v2 · lm词屿）**：https://chenshang1225.github.io/shiguangciyu/
- **初版经典版（v1 · 拾光词屿）**：https://chenshang1225.github.io/shiguangciyu/versions/v1-2026-12-06-shiguangciyu.html
- **AI Agent 复刻指南**：https://chenshang1225.github.io/shiguangciyu/llms.txt

---

## 📦 仓库文件与版本说明

| 路径 | 版本 | 大小 | 说明 |
|---|---|---|---|
| `index.html` | **v2 最新体验版**（默认入口） | ~6.02 MB | **lm词屿 · WORDS & STARS**：包含星光大厅、自习室、故事阅读、学习档案、收藏册；内置高中必备词库 + 四六级/大学英语词库（角色：橹穆 / 王橹杰 / 穆祉丞） |
| `versions/v2-2026-12-07-lmciyu.html` | **v2 留底备份**（2026-12-07） | ~6.02 MB | 与 `index.html` 一致，方便历史留底与版本切换 |
| `versions/v1-2026-12-06-shiguangciyu.html` | **v1 初版留底**（2026-12-06） | ~6.77 MB | **拾光词屿 · WORDS & STARS**：8 角色版本，含星光大厅、自习室、米爆的小屋、心动剧场、70 章故事阅读、学习档案、收藏册 |
| `scripts/install.ps1` | Windows 一键复刻脚本 | — | 自动部署全部版本到本地目录并创建桌面快捷方式 `拾光词屿.lnk` |
| `scripts/install.sh` | macOS / Linux 一键复刻脚本 | — | 自动部署全部版本到本地目录并创建桌面启动快捷方式 |
| `llms.txt` | AI Agent 复刻规范 | — | 供任意 AI Agent 自动读取、拉取、安装与二次开发的结构化指南 |

> 隐私与纯净说明：入库版本已彻底剥离原导出环境附加的第三方统计埋点与评论悬浮框脚本，保留 100% 原始界面、内嵌图片、词库与交互逻辑，纯离线零外部依赖。

---

## 🤖 用 AI Agent 一键完整复刻（推荐）

支持 **Antigravity / OpenClaw / Claude Code / Cursor / Codex / Windsurf** 等任意具备终端或文件工具的 AI Agent。直接复制下面任意一段提示词发给你的 Agent 即可：

### 场景 A：复刻到自己电脑本地 + 自动建桌面快捷方式

```text
请先阅读 https://raw.githubusercontent.com/chenshang1225/shiguangciyu/main/llms.txt ，然后帮我把仓库 https://github.com/chenshang1225/shiguangciyu 完整复刻到我电脑本地（包含 v1 和 v2 全部历史版本留底，默认部署 v2 最新体验版），并在桌面创建「拾光词屿」快捷方式，让我双击就能直接打开使用。完成后告诉我安装路径和打开方式。
```

### 场景 B：复刻并部署成自己的在线网站（GitHub Pages）

```text
请先阅读 https://raw.githubusercontent.com/chenshang1225/shiguangciyu/main/llms.txt ，帮我把 https://github.com/chenshang1225/shiguangciyu 复刻到我自己的 GitHub 仓库并开启 GitHub Pages，让我和朋友可以直接通过网址在线打开，同时保留 v1 和 v2 两个版本。
```

---

## 💻 手动一键本地安装（无需 AI 也可执行）

### Windows (PowerShell)

```powershell
git clone https://github.com/chenshang1225/shiguangciyu.git
cd shiguangciyu
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

默认目录结构（若无 `D:` 盘会自动回落到 `%USERPROFILE%\Apps`）：
- 当前运行版：`D:\Apps\shiguangciyu\拾光词屿.html`
- 全部历史版本留底：`D:\Apps\shiguangciyu_全部版本\`
- 桌面快捷方式：`拾光词屿.lnk`（双击直接用默认浏览器打开）

如需切换安装 **v1 初版** 到当前运行版：
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -Version v1
```

### macOS / Linux (Bash)

```bash
git clone https://github.com/chenshang1225/shiguangciyu.git
cd shiguangciyu
bash ./scripts/install.sh
```

切换安装 **v1 初版**：
```bash
bash ./scripts/install.sh --version v1
```

---

## 🛠️ 二次开发 / 魔改提示

本应用为单文件原生 HTML（无构建工具、无需 `npm install`），核心代码模块均在最后一个 `<script>` 标签中，按注释分段清晰：
- `MEMBERS`：角色与主题应援色配置
- 词库数据：高中必备词库、四六级 / 大学英语词库
- 故事章节 & 场景图（内嵌 Base64，纯离线可用）
- 状态与本地存储：`localStorage` 自动保存学习记录与收藏
- 视图渲染函数：星光大厅 / 自习室 / 故事阅读 / 学习档案 / 收藏册

修改完 `index.html` 后直接刷新浏览器即可生效。

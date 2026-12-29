# Aurora Glass

极光玻璃风格的 Steam 主题。仓库：[github.com/longmeng-QAQ/-steam-](https://github.com/longmeng-QAQ/-steam-)玻璃拟态面板 + 极光渐变 + 可选自定义背景图，中英文界面都能用。

![Skin format](https://img.shields.io/badge/format-skin.json-4cc9f0) ![Millennium](https://img.shields.io/badge/Millennium-theme-a86bff) ![CSS](https://img.shields.io/badge/CSS-vanilla-24304a) ![License](https://img.shields.io/badge/license-MIT-93a4bf)

## 特性

- **玻璃拟态面板**：弹窗、右键菜单、输入框统一走 `backdrop-filter` 毛玻璃 + 描边 + 内高光。
- **极光渐变背景**：三层径向渐变叠在基色上，可开极慢的漂移动画（可关）。
- **一处改色，处处生效**：颜色全部走 `colors.css` 的 `--ag-*` 变量，生成后在 **Steam → 设置 → 主题 → 编辑** 里直接改。
- **自定义背景图**：往 `assets/backdrop.jpg`（或 `.png` / `.webp`）丢一张图，主题页勾选「自定义背景图」即可。
- **中英双语**：设置项与颜色名都带 中文 / English 对照。
- **低开销**：只覆盖颜色与质感，不动布局；动画仅用 `transform / background-position`，并尊重 `prefers-reduced-motion`。


## 下载安装包

不想手动放文件的话，直接下载 Release 里的安装器：

- **AuroraGlass-Setup.exe** — 双击 → 点「安装主题」→ 重启 Steam → 设置里选 Aurora Glass；点「一键还原」可恢复原状。只需这一个文件，主题已内嵌。
- **AuroraGlass-theme.zip** — 解压后把整个文件夹放到 Steam\millennium\themes\AuroraGlass\，效果相同。

直链（点开即下载）：

- 安装器 exe：https://github.com/longmeng-QAQ/-steam-/releases/download/v1.1.1/AuroraGlass-Setup.exe
- 主题包 zip：https://github.com/longmeng-QAQ/-steam-/releases/download/v1.1.1/AuroraGlass-theme.zip

发布页（含更新记录）：https://github.com/longmeng-QAQ/-steam-/releases

## 安装

前置：[Millennium](https://docs.steambrew.app/users/getting-started/installation)（Steam 主题加载框架）。

### 方式一：手动

把仓库整个文件夹放进：

```
<Steam 安装目录>\millennium\themes\AuroraGlass\
```

（`Steam 安装目录` 一般是 `C:\Program Files (x86)\Steam`，也可以通过 Steam 快捷方式右键 → 打开文件所在位置 找到。）

重启 Steam → 顶部菜单 **Millennium** 或 **设置 → 主题** → 在主题列表里选 **Aurora Glass**。

本仓库根目录就是主题根目录（`skin.json` 在根上），所以 clone / 下载 zip 后直接拷整个目录即可，不需要再进一层子目录。

### 方式二：一键（Windows）

仓库里的 `install.ps1` 会通过注册表自动定位 Steam 路径并复制：

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

卸载：

```powershell
powershell -ExecutionPolicy Bypass -File .\uninstall.ps1
```

两个脚本都只动 `millennium\themes\AuroraGlass\` 这一个目录，不碰 Steam 其它文件。

### 方式三：exe 一键安装 / 还原（Windows）

下载 `AuroraGlass-Installer.exe`（单个文件，无需安装任何运行时），双击打开：

1. 自动填好 Steam 目录（可点「浏览…」修改）；
2. 点「安装主题」→ 主题会解压到 `millennium\themes\AuroraGlass\`；
3. 重启 Steam，在「设置 → 主题」里选 **Aurora Glass**；
4. 想撤回时点「一键还原」→ 把该主题目录恢复成安装前的样子。

说明：

- **只碰一个目录**：`<Steam>\millennium\themes\AuroraGlass\`，不修改 Steam 其它文件（exe 里没有任何 Steam 主程序操作）。
- **备份**：安装前若该目录已存在，会整体移动到 `AuroraGlass.backup` 再装新的；还原时把备份原样放回。重复「安装→还原」会还原成**首次安装前**的状态，备份始终只有一份。
- **需先关闭 Steam**：检测到 Steam 在运行时会拒绝操作，避免文件被占用。
- **前提**：Steam 里已经装过 Millennium。未装时脚本会明确提示，不会乱写文件。

自己重新编译（可选，改完主题后）：

```powershell
powershell -ExecutionPolicy Bypass -File .\build-installer.ps1
```

（用系统自带的 csc 编译，主题会被打进 exe 作为内嵌资源，所以单独复制 exe 也能用。）

## 配置

进入 **Steam → 设置 → 主题 → Aurora Glass → 编辑**：

| 设置项 | 说明 |
| --- | --- |
| 极光动态背景 / Animated Aurora | 开 = 背景缓慢漂移；关 = 静态渐变，帧率更低 |
| 自定义背景图 / Custom Backdrop | 开 = 用 `assets/backdrop.*` 作为背景底图 |
| 主色 / 辅助色 / 底色 / 描边 / 文字… | 颜色选择器，实时生效 |

颜色变量（`colors.css`）一览：

```css
:root {
  --ag-accent: #4cc9f0;        /* 主色 */
  --ag-accent-2: #a86bff;      /* 渐变副色 */
  --ag-bg: #0b0f18;            /* 底色 */
  --ag-panel: #121826;         /* 面板实色底 */
  --ag-border: #24304a;        /* 描边 */
  --ag-text: #e6edf8;          /* 主文字 */
  --ag-text-dim: #93a4bf;      /* 次文字 */
  --ag-glass: 0.72;            /* 玻璃不透明度，0.55–0.85 */
  --ag-glow: 0.35;             /* 光晕强度，0.2–0.6 */
}
```

> `--ag-glass` / `--ag-glow` 是数值字段，颜色选择器里可能不显示，直接改 `colors.css` 即可。

### 自定义背景图

把图片放到：

```
assets/backdrop.jpg   （或 .png / .webp，三选一）
```

然后在主题设置里勾选 **自定义背景图 / Custom Backdrop**。图片会被自动探测并提供给背景层，玻璃面板会把图透出来；建议用暗色、低对比的图，亮图可再调低 `--ag-glass`。

## 文件结构

```
steam-aurora-glass/
├─ skin.json                 # 主题元数据、颜色表、可选开关
├─ colors.css                # 颜色变量（Steam 颜色编辑器读取）
├─ libraryroot.custom.css    # 主窗口样式（核心）
├─ libraryroot.custom.js     # 背景图探测脚本
├─ aurora-motion.css         # 可选：极光漂移动画
├─ backdrop.css              # 可选：自定义背景图
├─ assets/                   # 背景图放这里
├─ install.ps1 / uninstall.ps1
├─ README.md
└─ LICENSE
```

## 兼容性

- 针对 Steam 桌面客户端的新版界面（CEF + React）。Steam 的类名是编译期生成的短哈希，**大版本更新后选择器可能失效**；本主题尽量只依赖稳定类名（`DesktopUI` / `DialogButton` / `ModalDialogPopup` / `DialogHeader` 等）与 `:root` 变量，失效概率相对低。
- 不动布局、不注入网络请求、不采集数据，符合 [Millennium 主题规范](https://docs.steambrew.app/themes/introduction/guidelines)。
- 需要 `backdrop-filter` 支持（Steam 的 CEF 基于 Chromium，支持）。

## 排错

| 现象 | 处理 |
| --- | --- |
| 设置里看不到主题 | 确认 `skin.json` 在 `<Steam>\millennium\themes\AuroraGlass\` 根上，且 JSON 合法 |
| 颜色不生效 | Steam 设置里重新选一次主题；或检查 `colors.css` 是否被改成非法色值（只支持 hex / rgb / rgba） |
| 玻璃变成纯色 | 显卡驱动或远程桌面环境关闭了模糊，属正常降级，其余配色仍生效 |
| 背景图不显示 | 文件名必须是 `assets/backdrop.jpg` 或 `.png` / `.webp`，且勾选了自定义背景图 |

## 许可

MIT，见 `LICENSE`。

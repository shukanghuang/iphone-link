<div align="center">

<img src="assets/logo.png" alt="iPhone Link Logo" width="116" height="116">

<h1>iPhone Link v5.2.0（简体中文版）</h1>
<p><strong>把 iPhone / iPad 屏幕原生投到 Windows，USB 与 Wi‑Fi 都能用。</strong><br>100% 纯原生 Rust（Slint + DirectComposition）· 零 WebView2 · 零 Python · 零 PowerShell</p>

<p>
  <a href="https://github.com/shukanghuang/iphone-link/releases/latest"><img src="https://img.shields.io/badge/Version-v5.2.0_简体中文-0078D4?style=flat-square" alt="Version v5.2.0"></a>
  <a href="https://github.com/shukanghuang/iphone-link/releases"><img src="https://img.shields.io/badge/Windows-10%20%26%2011%20(64--bit)-0078D4?style=flat-square" alt="Windows 10 and 11 64-bit"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--3.0-2563EB?style=flat-square" alt="License GPL-3.0"></a>
</p>

<p>
  <a href="https://github.com/shukanghuang/iphone-link/releases/tag/v5.2.0"><img src="https://img.shields.io/badge/下载_v5.2.0_安装包-0078D4?style=for-the-badge&logo=windows&logoColor=white" alt="下载 v5.2.0"></a>
</p>

</div>

---

**iPhone Link v5.2.0** 是一个免费、开源（GPL‑3.0）的 Windows 10/11 iPhone 与 iPad 投屏/远程控制工具。它由 **Kelvin Daniyar** 原创（上游仓库：[kelvindaniyar/iphone-link](https://github.com/kelvindaniyar/iphone-link)），本仓库是其中文汉化分支。

本分支的改动：

- **默认简体中文界面**：原生 Rust/Slint 界面与旧版 Web 回退界面的文案默认全部为简体中文，可在设置中一键切换 English / 简体中文。
- **更新源指向本 Fork**：应用内“检查更新”改为读取 `shukanghuang/iphone-link` 的 Releases，版本号升级为 `5.2.0`。
- **文档中文化**：本 README 与发布说明改为简体中文。

> 原项目版权归 Kelvin Daniyar 所有，继续遵循 **GPL‑3.0** 许可证发布；原项目的功能、协议实现与贡献者致谢见文末。

---

## 主要功能

- **USB / Wi‑Fi 投屏与控制（iOS 27+）**：60 FPS 画面、鼠标、键盘、触控板手势、横竖屏切换、息屏隐身（`Alt+D`）等。
- **Wi‑Fi 无线连接**：首次 USB 配对后可在同一局域网内无线投屏，无需一直插线。
- **iPhone 音频直传 PC（48 kHz）**：USB 与 Wi‑Fi 均可把手机声音直接送到 Windows WASAPI，无需蓝牙配对；蓝牙仍保留为手动备选。
- **内置 LocalSend 双向文件传输**：支持把照片、视频、文件夹拖进窗口发送到 iPhone，也支持从 iPhone 发回 PC（TLS 1.3 + mTLS、PIN 校验、自动保存目录）。
- **双向通用剪贴板**：Windows 剪贴板与 iOS 剪贴板互通，支持文本、图片以及 Share Sheet 复制的链接，无需在 iPhone 安装额外 App。
- **AirPlay 接收（iOS 17–26）**：老版本 iOS 可通过 Wi‑Fi AirPlay 镜像画面与声音（仅观看与收听，不支持键鼠控制）。
- **轻量原生**：单进程、待机约 45 MB 内存、零 WebView2、零 Python、零 PowerShell 运行时依赖。

---

## 下载与安装（v5.2.0）

请从本仓库的 Releases 页面下载最新构建：

- [GitHub Releases（v5.2.0）](https://github.com/shukanghuang/iphone-link/releases/tag/v5.2.0)
- **安装版（推荐）**：`iPhone-Link-v5.2.0-Setup.exe`
- **便携版 ZIP**：`iPhone-Link-Win64-Native-Rust-v5.2.0.zip`

安装包会一并安装 Apple USB 驱动、HEVC 视频扩展并配置 LocalSend 所需的 TCP/UDP `53317` 防火墙规则；便携版解压后直接运行 `iphone-link-v4.exe` 即可（首次使用 iOS 27+ 设备时应用会引导安装 Developer Disk Image / HEVC 组件）。

> 如果只使用 AirPlay（iOS 17–26）或电脑已有 HEVC 扩展，便携版也可以直接使用。

---

## 使用提示

### 一、安装准备

1. 推荐使用安装版：双击 `iPhone-Link-v5.2.0-Setup.exe`，按提示完成安装。安装包会一并安装 Apple Mobile Device 支持、HEVC 视频扩展，并配置 LocalSend 所需的防火墙规则。
2. 电脑上的 iTunes / 3uTools 等软件可能占用 Apple 驱动；如果连接不上，先退出这些软件（必要时在任务管理器结束相关进程）。
3. 使用原装或支持数据传输的 USB 线（纯充电线无法识别设备）。
4. 解锁 iPhone，并将手机连接到电脑。
5. 手机弹出「是否信任此电脑」时选择**信任**，并输入锁屏密码。
6. iOS 27 完整控制如果提示开启开发者模式：进入 iPhone「设置 → 隐私与安全性 → **开发者模式**」，打开后按提示重启手机并确认。

### 二、USB 连接

1. 打开 iPhone Link。
2. 插上手机，保持解锁并已信任此电脑。
3. 软件识别设备后，点击「开始镜像」即可开始投屏。
4. iOS 27+ 设备才会提供鼠标点按、键盘输入等完整控制；iOS 17–26 设备仅支持 AirPlay 观看与收听。
5. 首次加载驱动 / DDI（Developer Disk Image）可能需要等待一会儿。
6. 窗口默认上下铺满工作区高度，宽度按手机 / 平板画面比例自动计算；可在设置中点击「重置默认尺寸（铺满高度）」恢复。

### 三、Wi‑Fi 无线连接

- **iOS 27+**：先用 USB 成功连接一次，在应用中点击「设置 Wi-Fi」完成配对；之后拔掉数据线，在同一局域网下即可无线使用。
- **iOS 17–26**：在 iPhone 控制中心点击「屏幕镜像」，选择电脑端 iPhone Link 的 AirPlay 接收端（默认端口 8765）；此模式只能投屏 + 传输声音，不支持鼠标键盘控制。
- 界面语言可在设置中切换：`简体中文`（默认）/ `English`。

### 常用快捷键（v5.2.0）

| 快捷键 | 功能 |
|---|---|
| `Alt + V` | 将电脑剪贴板文本粘贴 / 输入到 iPhone |
| `Alt + U` | 唤醒并自动解锁 iPhone（输入 PIN；PIN 通过 Windows DPAPI 本地保存） |
| `Alt + D` | Stealth Dim 隐身变暗（压暗 iPhone 屏幕，PC 画面保持正常） |
| `Alt + C` | 对 iPhone 屏幕进行多帧 OCR，并把文字复制到电脑剪贴板 |
| `Alt + M` | 静音 / 恢复 iPhone 在 PC 上的声音 |
| `Alt + L` | 锁定 iPhone 屏幕 |
| `Alt + H` | 快速切换横竖屏 |
| `Alt + ←` | 应用内返回（Swipe Back） |
| `Alt + B` | 抓取并复制当前页面链接 |
| `Alt + R` | 清理缓存 |
| `Ctrl + 1` / `Ctrl + 2` | 返回主屏幕 / 打开最近任务 |
| `Ctrl + K` | 显示 / 隐藏 iOS 屏幕键盘 |
| `Ctrl + A` / `Ctrl + C` / `Ctrl + V` / `Ctrl + X` / `Ctrl + Z` | 全选 / 复制 / 粘贴 / 剪切 / 撤销 |
| `F11` | 切换全屏 |

---

## 兼容性

| 平台 | 支持情况 | 说明 |
|---|---|---|
| iPhone / iPad（iOS 27+） | 完整 USB & Wi‑Fi 60 FPS 投屏 + 键鼠控制 | 需要设备信任与 Developer Disk Image 组件（应用内自动引导） |
| iPhone / iPad（iOS 17–26） | AirPlay H.264/AAC（仅观看与收听） | 同一局域网内通过控制中心“屏幕镜像”连接 |
| Windows 11（64 位） | 完整支持 | 原生 DWM 半透明效果 + 系统 HEVC |
| Windows 10（64 位） | 完整支持 | 安装包已内置 HEVC 扩展与 Apple 驱动；便携版可仅使用 AirPlay（H.264） |

---

## 从源码构建

需要 Rust 工具链（含 Windows 目标）与 Slint 依赖；仓库已内置本地依赖 crate（`rust-v4/crates/local`）。

```powershell
cd rust-v4
cargo build --release -p iphone-link-desktop
```

Windows 上生成的程序位于 `rust-v4\target\release\iphone-link-v4.exe`。便携包需同时带上：

- `rust-v4\bins\playfair.dll`、`rust-v4\bins\zlaac.dll`
- `assets\`（图标、logo 等）
- `handset\web\`（旧版 Web 回退界面，仅在兼容模式使用）

Linux 交叉编译 Windows 版本（本仓库发布包的构建方式）需要 `gcc-mingw-w64-x86-64-win32` 并设置：

```bash
rustup target add x86_64-pc-windows-gnu
export CARGO_TARGET_X86_64_PC_WINDOWS_GNU_LINKER=x86_64-w64-mingw32-gcc
export CC_x86_64_pc_windows_gnu=x86_64-w64-mingw32-gcc
export AR_x86_64_pc_windows_gnu=x86_64-w64-mingw32-ar
export CXX_x86_64_pc_windows_gnu=x86_64-w64-mingw32-g++
cargo build --release --target x86_64-pc-windows-gnu -p iphone-link-desktop
```

---

## 致谢与许可证

- **原作者 / 上游项目**：[Kelvin Daniyar (@kelvindaniyar)](https://github.com/kelvindaniyar) · [iphone-link](https://github.com/kelvindaniyar/iphone-link)
- **开源致谢**：`teyboxv1/pane-iphone-mirror-windows`、`jkcoxson/idevice`、`doronz88/pymobiledevice3` 等（详见上游 README）。
- **许可证**：[GPL‑3.0](LICENSE)。本分支同样以 GPL‑3.0 发布，源码修改与分发遵循同一许可证。
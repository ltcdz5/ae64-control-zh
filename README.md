# AE64 Control 简体中文版

> 江湾（Everglide）AE64 Pro / AE64 Max 的本地键盘驱动：界面全中文，免安装 Windows 便携版，直接通过 WebHID 读写键盘。

![license](https://img.shields.io/badge/license-MIT-blue)
![platform](https://img.shields.io/badge/platform-Windows%2010%2F11-lightgrey)
![ui](https://img.shields.io/badge/UI-%E7%AE%80%E4%BD%93%E4%B8%AD%E6%96%87-red)

## 下载

**[→ 下载最新便携版](../../releases/latest)**

- 文件名：`AE64-Control-zh-<版本>-portable.zip`（约 156 MB）
- 解压后双击 `AE64 Control 中文版.exe`，无需安装、不写注册表
- 首次运行若弹出 SmartScreen，选择「更多信息 → 仍要运行」（未做代码签名）

支持键盘：**AE64 Pro**（江湾 Everglide，USB `1CA6:300A` / 板卡 `0030000A`）、**AE64 Max**（USB `1CA6:300D` / 板卡 `0030000D`）。

## 功能

- **行程**：逐键触发行程、Rapid Trigger（按下/抬起灵敏度、联动）、顶部/底部死区
- **高级键**：DKS、MPT、SOCD、Rappy Snappy
- **轴体**：按厂商目录选择型号并写入行程与曲线系数，支持自定义轴体和轴体包
- **按键映射**：多层重映射、组合键、宏引用
- **灯光**：灯效、颜色、亮度、逐键灯效
- **宏**：录制、编辑、回放
- **校准与诊断**：逐键校准、按键测试、回报率、固件信息、设备诊断
- **其他**：配置档、打字测试、手柄模拟（AGP1）、固件升级

## 为什么不用官方网页驱动

官方驱动 `hub.xsyd.top` 依赖后端 `api.sparklinkplayjoy.com`。该接口曾长时间预检 4.7 秒并返回 401/403，页面会卡在加载、设备列表为空。

本项目是纯本地驱动：键盘通过 WebHID 直连，所有读写都在本机完成，不访问任何厂商服务器。

## 中文支持范围

| 位置 | 内容 |
| --- | --- |
| `src/i18n/zh.ts` | 主词条表：导航、设备、通用组件 |
| `src/i18n/zh/*.ts` | 15 个页面模块：概览、性能、轴体、按键映射、配置、设备设置、灯光、校准、宏、打字测试、高级键、诊断、固件、手柄、行程测量 |
| `src/data/switch-name-zh.json` | 77 个轴体型号的中文名，取自厂商轴体目录的 `axis_name` |
| `src/data/ready-name-zh.json` | 53 个现成轴体 + 5 个不兼容型号的中文名（无官方中文的型号保留原名） |
| `src/i18n/locale.ts` | 增加 `zh`，系统语言为中文时默认启用 |
| `src/components/shell/SidebarFooter.vue` | 左下角语言切换：中 / VI / EN |

轴体型号优先使用官方中文名（如「八宝轴钻石·海洋之心」「磁玉 Ultra」「万磁王 Pro」）；没有官方中文的型号保留英文原名，避免生造译名。

## 构建

环境：Windows 10/11 + Node.js 20 以上（开发时使用 Node 24 / npm 11）。

```bat
:: 安装依赖 → 构建前端 → 同步资源 → 打包 Electron 便携版
build-zh.cmd
```

手动步骤：

```bash
npm install
npm run build:desktop
npx electron-packager electron-app "AE64 Control 中文版" ^
  --platform=win32 --arch=x64 --out=release-electron --overwrite ^
  --icon=electron-app/icon.ico
```

产物在 `release-electron/AE64 Control 中文版-win32-x64/`，整个目录可直接拷贝运行。

其他脚本：

```bash
npm run typecheck   # vue-tsc 类型检查
npm run test        # 单元测试
npm run build       # 构建网页版（dist/）
```

## 已验证

- Windows 11 + AE64 Pro：启动即显示 `AE64 Pro 已连接 · 0.5 ms`，固件 `0.1.0.0`，回报率 `8000 Hz`
- 无需手动选设备：`select-hid-device` 自动选中 `1CA6:300A` / `1CA6:300D`
- 概览、性能、轴体、设备设置页面确认全中文；轴体型号显示官方中文名
- 打包后的 zip 解压到新目录单独运行，连接与保存均正常

## 延迟调参建议

1. 设备设置 → 回报率：`8000 Hz`
2. 性能 → 触发行程：`1.0–1.2 mm`
3. 性能 → Rapid Trigger：按下 / 抬起灵敏度 `0.1–0.2 mm`，轴体抖动明显的键适当放宽，避免误触

## 目录结构

```
src/               前端源码（Vue 3 + Vite）
src/i18n/          vi / en / zh 三套词条
src/data/          轴体目录、现成轴体、显示名映射
electron-app/      Electron 外壳：本地 HTTP 服务 + WebHID 自动授权
src-tauri/         上游 Tauri 外壳（本仓库未使用）
```

## 与上游的关系

- 上游：[NovaSeele/ae64-driver](https://github.com/NovaSeele/ae64-driver) v0.3.1（MIT）
- 本仓库在上游基础上增加了简体中文词条、轴体中文名映射和 Electron 便携封装，并保留完整上游提交历史
- 上游英文文档见 [README.upstream.md](README.upstream.md)，越南语见 [README.vi.md](README.vi.md)

## 许可

沿用上游 MIT License，见 [LICENSE](LICENSE)。原版权归 NovaSeele 所有。

---

### English

A Simplified-Chinese localization of [NovaSeele/ae64-driver](https://github.com/NovaSeele/ae64-driver) v0.3.1, packaged as a portable Windows app (Electron + WebHID auto-grant). Full Chinese UI with switch model names from the vendor catalog. For the JiangWan (Everglide) AE64 Pro / AE64 Max. Download the portable zip from [Releases](../../releases). MIT licensed.

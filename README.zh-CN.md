# AE64 Control 简体中文版

Everglide AE64 Pro / AE64 Max（星闪悦动，USB `1CA6:300A` / `1CA6:300D`）的**本地**键盘驱动，
界面全中文，并封装成 Windows 绿色便携 exe。

## 这个仓库是什么

- 上游：[NovaSeele/ae64-driver](https://github.com/NovaSeele/ae64-driver) v0.3.1（MIT）
- 本仓库在 v0.3.1 基础上做了三件事：
  1. 完整简体中文翻译（14 个页面模块 + 主词条表，约 410 条）
  2. 语言切换器加入「中」，系统语言为中文时默认中文
  3. 增加 `electron-app/` 桌面外壳：内置本地 HTTP 服务 + WebHID 自动授权，打包成免安装 exe

上游的越南语 / 英语界面保持原样，可随时在左下角切换。

## 为什么不用官方网页驱动

官方驱动 `hub.xsyd.top` 依赖 `api.sparklinkplayjoy.com`，该接口曾长时间预检 4.7 秒并返回 401/403，
导致页面卡在加载、设备列表为空。本仓库完全不访问该服务，键盘通过 WebHID 直连本地。

## 汉化范围

| 文件 | 内容 |
| --- | --- |
| `src/i18n/zh.ts` | 主词条表（导航、设备、通用组件等） |
| `src/i18n/zh/*.ts` | 14 个页面模块：概览、性能、按键映射、配置、设备设置、灯光、校准、宏、打字测试、行程测量、高级键、诊断、固件、手柄 |
| `src/data/switch-name-zh.json` | 77 个轴体型号的中文名（取自厂商轴体目录的 `axis_name`），中文界面下优先显示 |
| `src/i18n/locale.ts` | `Locale` 增加 `zh`，并按系统语言自动选择 |
| `src/components/shell/SidebarFooter.vue` | 语言切换器加入「中」 |

## 构建

环境：Windows + Node.js 20+（开发时使用 Node 24 / npm 11）。

```bat
:: 一键构建前端 + 打包 exe
build-zh.cmd
```

手动步骤：

```bash
npm install
npm run build:desktop          # 产出 dist-desktop/
npx electron-packager electron-app "AE64 Control 中文版" ^
  --platform=win32 --arch=x64 --out=release-electron --overwrite ^
  --icon=electron-app/icon.ico
```

产物在 `release-electron/AE64 Control 中文版-win32-x64/`，整个目录可直接拷走运行。

## 实现要点

- `electron-app/main.js` 启动一个只监听 `127.0.0.1` 的静态服务，端口随机。
- `select-hid-device` 事件里自动选中 `1CA6:300A` / `1CA6:300D`，用户无需手动挑设备。
- `setDevicePermissionHandler` 持久放行该设备，第二次启动不再弹授权。
- 单实例锁：重复双击只会聚焦已有窗口。
- 外链交给系统浏览器，主窗口禁止新建窗口。

## 已验证

- Windows 11，AE64 Pro：启动即显示 `AE64 Pro 已连接 · 0.5 ms`，固件 `0.1.0.0`，回报率 `8000 Hz`
- 界面 9 个主页面全部中文，语言切换正常
- 轴体页显示中文型号（雪曜轴、冰曜轴、库里南轴、圣心万磁王），切到 EN 仍显示英文原名
- 打包后的 zip 解压到新目录单独运行，连接与保存均正常

## 延迟调参建议

1. 设备设置 → 回报率：`8000 Hz`
2. 性能 → 触发行程：`1.0–1.2 mm`
3. 性能 → Rapid Trigger：按下 / 抬起灵敏度 `0.1–0.2 mm`；轴体抖动明显的键适当放宽，避免误触

## 许可

沿用上游 MIT License，见 `LICENSE`。原版权归 NovaSeele 所有。

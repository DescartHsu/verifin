<div align="center">

<img src="assets/brand/verifin_icon_1024.png" width="112" alt="Veri Fin" />

# Veri Fin

**完全免费 · 本地优先的 Android 与 Windows 记账应用**

[官网](https://verifin.talyra42.top/) · [下载最新版（Android / Windows）](https://github.com/DescartHsu/verifin/releases/latest) · [产品文档](docs/product/product.md) · [问题反馈](https://github.com/LumiDesk/verifin/issues)

[![官网](https://img.shields.io/badge/官网-verifin.talyra42.top-346edb?style=flat-square)](https://verifin.talyra42.top/)
[![Release](https://img.shields.io/github/v/release/DescartHsu/verifin?style=flat-square&label=版本&color=346edb)](https://github.com/DescartHsu/verifin/releases)
[![Stars](https://img.shields.io/github/stars/LumiDesk/verifin?style=flat-square&label=Stars&color=f59e0b)](https://github.com/LumiDesk/verifin/stargazers)
[![Downloads](https://img.shields.io/github/downloads/DescartHsu/verifin/total?style=flat-square&label=下载&color=3498db)](https://github.com/DescartHsu/verifin/releases)
[![Issues](https://img.shields.io/github/issues/LumiDesk/verifin?style=flat-square&label=Issues&color=64748b)](https://github.com/LumiDesk/verifin/issues)
[![License](https://img.shields.io/badge/许可证-GPL--3.0--or--later-16a34a?style=flat-square)](LICENSE)

<br />

![Android](https://img.shields.io/badge/Android-3DDC84?style=flat-square&logo=android&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.47.2-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=flat-square&logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white)

<br />

![本地优先](https://img.shields.io/badge/本地优先-346edb?style=flat-square)
![无账号](https://img.shields.io/badge/无账号-16a34a?style=flat-square)
![无广告与遥测](https://img.shields.io/badge/无广告%20·%20无遥测-64748b?style=flat-square)
![可选 AI](https://img.shields.io/badge/可选%20AI-8b5cf6?style=flat-square)
![多币种](https://img.shields.io/badge/多币种-f59e0b?style=flat-square)
![加密备份](https://img.shields.io/badge/加密备份-0ea5e9?style=flat-square)

</div>

---

> 账本是你的，数据也是。

Veri Fin 提供 Android 记账应用和 Windows 局域网同步客户端。没有账号、没有自有服务端、没有广告，也不接入行为遥测。账本保存在你的设备上；只有你主动使用局域网同步、导出、WebDAV 备份或 AI 功能时，相关数据才会发送到你选择的目标。启用在线汇率时，应用会向 Frankfurter 查询本位币报价。

## Windows 电脑版与局域网同步

首次打开电脑版，点「连接手机」（如有多个网卡，选择与手机同网段的地址）。手机在首页右上角扫码，确认后电脑会打开手机的账本和布局。电脑接网线、手机连同一路由器的 Wi-Fi 即可。Windows 防火墙弹窗请选择专用网络。

两端共用首页、看板、资产、我的和记账编辑页。授权全部账本后，账本切换、账户、多币种流水、预算、票据图片和界面布局会双向同步。手机打开 Veri Fin 并解锁时，电脑保存修改后就会自动传回；手机回前台、重新解锁或恢复网络后会补同步。同一条记录在两端分别修改时，在手机同步页选择保留的版本。

旧版配对默认沿用原先授权的账本。在手机首页右上角点「授权同步全部账本」即可扩大范围。完整银行卡号、应用锁和服务凭据留在各自设备。旧版排队的电脑操作可从「旧版同步记录」核对。

在仓库根目录运行 `flutter pub get` 和 `flutter build windows --release`。构建机需要 Visual Studio 的 C++ 桌面开发工具、Windows SDK 和对应工具集的 x64 ATL。使用打好的便携包时，解压整个目录再运行 `verifin_desktop.exe`。

## 界面预览

<div align="center">

| 首页 | 资产 | 看板 |
| :---: | :---: | :---: |
| <img src="docs/screenshots/home.jpg" width="240" alt="首页" /> | <img src="docs/screenshots/assets.jpg" width="240" alt="资产" /> | <img src="docs/screenshots/reports.jpg" width="240" alt="看板" /> |

</div>

## 核心能力

- **快速记账**：支出、收入、转账，支持多级分类、多标签、图片附件、退款和周期记账。在「我的 → 分类管理 → 添加随手记收支分类」可选日常或经典账本，按原名添加两级分类。
- **账本与资产**：多账本隔离、多币种账户、同卡分币种余额与流水、离线汇率与可选的 Frankfurter 自动更新、信用账户、净资产与余额趋势；可点眼睛一键隐藏资产页金额。
- **预算与看板**：总预算、分类预算、按日预算、自定义预算周期，以及日常、月度、年度多维分析。
- **可选 AI**：用自己的 OpenAI 兼容端点记账、查询账目或识别图片；AI 只生成草稿，不会静默写入。
- **数据由你掌控**：账本保存在本地，支持加密备份、WebDAV、账单导入和本应用 CSV 导出。
- **Android 原生体验**：桌面小组件、快捷磁贴、本地提醒、系统分享入口和应用锁。

完整功能、数据口径与当前边界见 [产品文档](docs/product/product.md)，逐项验收标准见 [验收清单](docs/product/acceptance-checklist.md)。

## 技术栈

| 模块 | 技术实现 |
| --- | --- |
| 客户端 | Flutter 3.47.2、Dart 3，Android 主应用与 Windows 客户端 |
| 界面 | Material 3、`fl_chart`、`anchored_menu`，可选液态玻璃底栏 |
| 数据 | SQLite（`sqflite`）、SharedPreferences、分层数据库迁移 |
| 备份与安全 | AES-GCM + PBKDF2、流式 ZIP、WebDAV、Android SAF |
| AI | OpenAI 兼容端点、原生 Tool Calls、图片输入 |
| Android 集成 | 原生 RemoteViews 小组件、本地通知、快捷磁贴、MethodChannel |

## 下载

从 [GitHub Releases](https://github.com/DescartHsu/verifin/releases/latest) 下载 Android 的 `arm64-v8a` APK 或 Windows 的 x64 便携 ZIP。

- **[Google Play](https://play.google.com/store/apps/details?id=top.talyra42.verifin)**：推荐大多数用户使用，由商店按设备架构分发并自动更新；应用内隐藏「检查更新」入口。
- **[GitHub Releases](https://github.com/LumiDesk/verifin/releases)** / **[官网](https://verifin.talyra42.top/)**：GitHub 分发版提供 `arm64-v8a` APK；应用内「检查更新」只查询 GitHub 正式版并跳转对应 Release 页面，不下载、不安装 APK。

两个渠道使用同一个 `applicationId` 和同一签名，账目数据都只保存在设备本地。升级或切换渠道时可直接覆盖安装，**不要卸载旧版本或清除应用数据**；换机、重装或切换渠道前，仍建议先在「数据管理 → 本地备份」导出备份。

## 开发

```bash
flutter pub get
flutter run -d <android-device-id> --flavor diagnostic
flutter analyze && flutter test
```

开发环境使用 Flutter 3.47.2、JDK 17+（CI 固定 17）和 Android SDK（含 NDK 与 CMake）。日常调试必须使用独立数据目录的 `diagnostic` flavor；环境自检、真机验收和 release 检查见 [Android 开发](docs/dev/android-development.md)。

正式 APK/AAB 由 CI 构建，本地 APK 不作为交付物。渠道差异、R8 和签名约束以 [技术决策](docs/dev/tech-decisions.md) 与工作流为准。

## 文档

| 文档 | 内容 |
| --- | --- |
| [产品文档](docs/product/product.md) | 产品定位、功能范围与当前边界 |
| [验收清单](docs/product/acceptance-checklist.md) | 当前能力与 Android 验收项 |
| [架构导览](docs/dev/architecture.md) | 分层、源码导航与文档权威顺序 |
| [统一设计](docs/design/design-system.md) | 排版、材质、导航与交互规范 |
| [组件注册表](docs/design/components.md) | 可复用组件、弹窗和纯函数入口 |
| [技术决策](docs/dev/tech-decisions.md) | 数据口径、备份范围与关键技术取舍 |
| [Android 开发](docs/dev/android-development.md) | 工具链、真机调试与交付检查 |
| [贡献指南](CONTRIBUTING.md) | Issue 反馈与仓库维护约定 |

## Community

English-first Telegram group for usage questions, tips and release news:
[Verifin Community](https://t.me/verifin_app).

The group is not a support desk — bug reports and feature requests still go to
[Issues](https://github.com/LumiDesk/verifin/issues), where they can be searched and closed.
Admins never ask for passwords, backups or API keys.

## Star History

<a href="https://www.star-history.com/?type=date&repos=LumiDesk%2Fverifin">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/chart?repos=LumiDesk/verifin&type=date&theme=dark&legend=top-left" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/chart?repos=LumiDesk/verifin&type=date&legend=top-left" />
   <img alt="Star History Chart" src="https://api.star-history.com/chart?repos=LumiDesk/verifin&type=date&legend=top-left" />
 </picture>
</a>

## 支持项目

Veri Fin 完全免费，也不通过广告或数据变现。如果它帮到了你，欢迎在 [爱发电](https://afdian.com/a/talyra42) 支持项目；点一个 Star 或提交 Issue，同样很有帮助。

## 许可证

Veri Fin 基于 [GNU General Public License v3.0 or later](LICENSE) 发布。第三方组件和本地 vendor 源码保留各自的许可证。

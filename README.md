# FluxIDC

<p align="center">
  <img src="assets/images/idcflare_mark.png" width="128" alt="FluxIDC 图标">
</p>

<p align="center">
  面向 <a href="https://idcflare.com/">IDC Flare</a> 社区的非官方跨平台客户端
</p>

<p align="center">
  <a href="https://github.com/lmarch2/fluxidc/releases"><img src="https://img.shields.io/github/v/release/lmarch2/fluxidc?label=release" alt="GitHub Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/lmarch2/fluxidc" alt="License"></a>
  <img src="https://img.shields.io/badge/Flutter-3.50.2-02569B?logo=flutter" alt="Flutter 3.50.2">
  <img src="https://img.shields.io/badge/platform-Android%20%7C%20iOS%20%7C%20macOS%20%7C%20Windows%20%7C%20Linux-555" alt="支持平台">
</p>

<p align="center">
  <a href="https://github.com/lmarch2/fluxidc/releases">下载</a> ·
  <a href="docs/development.md">开发文档</a> ·
  <a href="https://github.com/lmarch2/fluxidc/issues">问题反馈</a> ·
  <a href="UPSTREAM.md">上游说明</a>
</p>

FluxIDC 基于 [FluxDO](https://github.com/Lingyan000/fluxdo) v0.2.33 适配，保留其 Flutter、Discourse、WebView 登录、原生网络核心和 Cookie 同步能力，并将站点、品牌、深链及平台包名切换到 IDC Flare。

> [!IMPORTANT]
> 本项目是社区维护的非官方客户端，与 IDC Flare 官方及 FluxDO 上游作者均无隶属关系。使用前请自行判断风险并妥善保管账号数据。IDC Flare 名称与图形标志归其权利人所有。

## 下载与安装

安装包请从 [GitHub Releases](https://github.com/lmarch2/fluxidc/releases) 获取。请勿从不明来源下载重新打包的安装包。

Android 安装包按 ABI 分开构建：

| 文件名后缀 | 适用设备 |
| --- | --- |
| `arm64-v8a` | 绝大多数近年的 Android 手机和平板 |
| `armeabi-v7a` | 较老的 32 位 Android 设备 |
| `x86_64` | Android 模拟器及少数 x86 设备 |

下载对应 APK 后，可直接在系统文件管理器中打开安装，或使用 ADB：

```bash
adb install -r FluxIDC-0.2.33-arm64-v8a.apk
```

未配置 Android 签名 secrets 时，CI 和本地 release 构建会回退到调试签名。不同签名的 APK 不能直接覆盖安装；遇到签名冲突时，应先备份应用数据，再卸载旧版本。

iOS Release 提供 arm64、最低 iOS 15.0 的 unsigned IPA。该文件不包含 App 代码签名和 provisioning profile，不能直接安装；需要使用 AltStore、TrollStore 或自己的 Apple Developer 证书重签。

## 当前状态

- 目标站点：`https://idcflare.com`
- Android 包名：`com.fdcflare.client`
- 自定义协议：`idcflare://`，同时保留 Discourse 标准 `discourse://auth_redirect`
- Android `arm64-v8a` release APK 已完成构建、包名、ABI、原生库和 v2 签名验证
- iOS arm64 unsigned IPA 已完成云端构建、Bundle ID、版本、原生符号和包结构验证
- macOS、Windows 和 Linux 工程已完成品牌与标识适配，仍需对应平台的完整构建验证
- Web 暂不支持；动态图、原生网络核心、AVIF 和 QuickJS 等功能依赖 `dart:ffi`
- 应用内自动更新从 FluxIDC 自有 GitHub Releases 检查；崩溃上报仍默认关闭
- Linux.DO 专属的 Credit、CDK、Connect、微应用广场和元宇宙服务已关闭

## 主要功能

- 浏览分类、话题、帖子、用户资料、书签和通知
- 发帖、回复、富文本与源码编辑、草稿同步、搜索及浏览历史
- 附件上传与音视频压缩、图片文字识别、全屏表格与稍后阅读
- WebView 登录兜底，兼容 Cloudflare 验证和站点 Cookie
- 深色模式、玻璃质感、可下载字体、动态取色及移动端与桌面端响应式布局
- Rust 统一原生核心（加密 DNS / ECH / 语法高亮 / SVG 光栅化）和 Discourse MessageBus 通知

## 从源码构建

需要 Flutter `3.50.2`（Dart SDK `^3.14.0`）、Rust `1.96+`、JDK `21`，以及目标平台对应的原生工具链。克隆仓库后建议使用 [`mise`](https://mise.jdx.dev/) 或 `dart tool/cli.dart` 一键初始化：

```bash
git clone --recurse-submodules https://github.com/lmarch2/fluxidc.git
cd fluxidc
mise install
mise init
```

运行桌面端：

```bash
mise dev macos
# 或不安装 mise：
dart tool/init_workspace.dart
dart tool/cli.dart dev macos
```

构建 Android arm64 APK：

```bash
dart tool/flutterw.dart build apk --release \
  --target-platform android-arm64
```

更多说明：

- [开发环境与日常命令](docs/development.md)
- [Flatpak 打包](docs/flatpak.md)
- [发布流程](docs/release.md)

## 站点适配

IDC Flare 常量位于 `lib/constants.dart`，站点能力与安全域名配置位于 `lib/config/sites/idcflare.dart`。自动更新使用 FluxIDC 自有 GitHub Releases；接入崩溃上报服务前，应先替换相应后端配置，再开启功能开关，避免向 FluxDO 上游的数据服务发送信息。

## 上游与许可证

本项目基于 FluxDO 修改，具体基线、子模块版本和保留项见 [UPSTREAM.md](UPSTREAM.md)。源代码继续使用 [GNU GPL v3](LICENSE)；分发修改版本时须遵守 GPL-3.0 的源码和许可证要求，并保留上游署名。

## 社区

感谢 [LINUX DO](https://linux.do/) 社区和 [IDC Flare](https://idcflare.com/) 社区对开源交流和项目成长的支持。

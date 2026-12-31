# WZM iOS Prototype

这是第一阶段的 SwiftUI 原型。它已经包含多人模式、地图选择、射击靶场入口和资源检查页面。

## 生成 Xcode 工程

在 Mac 上安装 Xcode 与 XcodeGen，然后在本目录运行：

```bash
xcodegen generate
open WZMOfflinePrototype.xcodeproj
```

也可以在 Xcode 里新建一个 iOS App，把 `Sources/WZMOfflinePrototype` 下的三个 Swift 文件加入工程。

## 当前范围

- 已有模式入口：大逃杀、多人模式、射击靶场
- 已有地图清单：Shipment、Luxury、Bitvela/Favela、Nuketown、Scrapyard
- 已有离线启动状态和资源检查页面
- 尚未接入原版战斗引擎和地图渲染

当前原版引擎仍是 Android ELF/JNI，不能在 iOS 上直接运行。要把地图真正加载进对局，需要 iOS 原生引擎或重建的 Metal/Unity/Unreal 运行时，再把启动按钮连接到真实加载器。

地图元数据和 SHA-256 清单在 `Resources/maps_manifest.json`。把经过验证的地图文件放入应用沙盒的 `Library/Application Support/WZMMaps/` 后，资源层可按清单校验文件名、大小和哈希。

原型资源包内已包含三张候选地图文件。它们首次打开资源检查页时会复制到沙盒并校验。当前工程仍是可正常签名的独立原型，不需要越狱。实际多人战斗和地图渲染需要后续接入 iOS 引擎。

## 没有 Mac 时的构建方式

工程内置了 `.github/workflows/ios-build.yml`。把 `WZM_iOS_Prototype` 上传到 GitHub 后，在 Actions 里手动运行 `iOS prototype build`，GitHub 的 macOS runner 会生成一个未签名的 iOS Simulator 包并提供下载。

模拟器包用于验证 UI 和资源层。安装到实体 iPhone 还需要 Apple Developer Team、开发证书和 provisioning profile。可以把这些配置放到 GitHub Actions secrets，也可以使用远程 Mac 完成最后签名。

## GitHub runner 不可用时

仓库还包含 `codemagic.yaml`。把仓库连接到 Codemagic 后选择 `ios-simulator` 工作流，可使用云端 macOS 构建未签名模拟器包。实体 iPhone 仍需要 Apple Developer 签名材料。

### 真机 IPA 工作流

`codemagic.yaml` 还包含 `auto-ios-device`。在 Codemagic Team settings 中启用 Apple Developer Portal 集成，并为 `local.wzm.offlineprototype` 配置自动签名后，选择该工作流即可生成 `build/ios/ipa/*.ipa`。如果你使用自己的 Bundle ID，需要同时修改 `project.yml` 和 `codemagic.yaml` 中的 Bundle ID。


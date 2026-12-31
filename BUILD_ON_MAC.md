# 在 Mac 上构建并安装

## 环境

- macOS
- Xcode 15 或更新版本
- XcodeGen，可选。没有 XcodeGen 时也可以在 Xcode 里新建 iOS App 并加入 `Sources/WZMOfflinePrototype`。
- 一台已加入 Apple Developer Team 的 iPhone 或 iPad

## 构建

```bash
cd WZM_iOS_Prototype
xcodegen generate
open WZMOfflinePrototype.xcodeproj
```

在 Xcode 中选择你的 Team，确认 Bundle Identifier 为唯一值，然后选择真机并运行。这个流程使用正常的 iOS 开发签名，不需要越狱。

## 资源验证

原型包里的三张候选地图位于 `Resources/WZMMaps/`。首次打开资源检查页时，应用会复制到：

```text
Library/Application Support/WZMMaps/
```

页面会计算 SHA-256。文件通过校验只代表资源完整，不能证明原版 Android 引擎能够在 iOS 加载它们。

## 运行边界

当前工程能正常运行大厅、多人模式入口、靶场入口、地图选择和资源检查。真正的多人战斗、碰撞、AI、材质和地图渲染还需要 iOS 原生引擎或新的 Metal/Unity/Unreal 运行时。Android `libgame.so`、JNI 和 APK 签名不能直接用于 iOS。


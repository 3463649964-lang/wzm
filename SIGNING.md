# iOS 签名与闪退说明

## 结论

用 Xcode 以同一个 Apple Team、Bundle ID、Provisioning Profile 正常编译和签名时，不会出现 Android 那种“原 APK 私钥不匹配，重签包无法覆盖安装”的问题。

签名通过只说明系统允许安装和加载应用。它不能保证地图引擎、Metal 资源、内存布局或线程生命周期正确。

## 仍可能遇到的情况

- 换了 Team ID 或 Bundle ID，系统会把它视为另一个应用，无法覆盖更新
- Provisioning Profile 过期或设备不在签名范围内，应用会无法启动
- Entitlements 与能力配置不一致，可能在安装或启动阶段被系统拒绝
- Android ELF/JNI 代码被错误移植到 iOS，可能出现原生崩溃
- 地图资源格式、纹理压缩、Metal shader 或内存峰值不兼容，也会闪退

## 这次工程的处理方式

原型使用标准 iOS App 签名流程，不包含 Android APK 重签逻辑。真正接入引擎后，应在每个阶段记录设备日志、崩溃符号和资源加载状态，先验证启动，再验证多人入口，最后逐张验证地图。

## 是否需要越狱

不需要越狱。正常的 SwiftUI/Metal 重建版可以用 Xcode 的开发签名、Ad Hoc 或 TestFlight 安装到未越狱设备。越狱只会出现在直接改写原版二进制、注入未签名代码或绕过系统签名的路线中，这不是当前原型采用的路线。


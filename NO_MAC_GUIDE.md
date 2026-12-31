# 没有 Mac 时的 iOS 构建流程

## 1. 先确认云端构建

仓库已经包含两个 Codemagic 工作流。

- `ios-simulator` 生成模拟器包，只能用于 Mac 的 iOS Simulator。
- `auto-ios-device` 生成实体 iPhone 使用的开发版 IPA。

Windows 不能直接运行模拟器包，也不能在本机执行 Xcode。没有 Mac 时，构建交给 Codemagic 云端完成。

## 2. 配置真机签名

在 Codemagic 的 Team settings 中连接 Apple Developer Portal，使用自己的 Apple Developer 团队和已注册的 Bundle ID。

当前工程的占位 Bundle ID 是 `local.wzm.offlineprototype`。如果该 ID 尚未注册，请在 `project.yml` 和 `codemagic.yaml` 同时改成你团队中已注册的 ID，然后提交到 GitHub。

不要把 Apple 密码、验证码或私钥发到聊天中。签名材料只放在 Codemagic 的加密设置里。

## 3. 启动真机构建

1. 打开 Codemagic 的仓库应用。
2. 选择工作流 `auto-ios-device`。
3. 确认 Apple Developer Portal 集成和自动签名已启用。
4. 点击 Start new build。
5. 构建完成后，在 Artifacts 下载 `build/ios/ipa/*.ipa`。

如果日志提示 Bundle ID、证书或 provisioning profile 不匹配，先修正 Codemagic 的签名配置，再重新构建。模拟器工作流成功并不代表真机签名已经配置完成。

常见错误 `No matching profiles found for bundle identifier "local.wzm.offlineprototype" and distribution type "development"` 表示 Codemagic 还没有可用的开发描述文件。此时在 Apple Developer 后台注册同名 App ID，登记测试设备 UDID，再在 Codemagic Team settings 的 Apple Developer Portal 集成中启用自动签名。也可以把 `project.yml` 和 `codemagic.yaml` 中的占位 Bundle ID 一起改成你已经注册的 App ID。

## 4. 在 Windows 上安装到 iPhone

把 IPA 下载到 Windows 后，可以使用 AltStore/SideStore 或 Sideloadly 这类本地侧载工具。工具需要你在本机完成 Apple 登录和设备配对，登录信息不要交给第三方。

首次启动前，在 iPhone 的“设置-通用-VPN 与设备管理”中信任对应开发者。若使用免费 Apple 账号，签名有效期和可安装应用数量会受 Apple 限制。付费 Apple Developer 账号更适合持续测试。

## 5. 当前工程边界

这个仓库目前是 SwiftUI 离线原型，包含多人模式入口、靶场入口、地图清单和资源校验页。它还没有接入原版 Android ELF/JNI 战斗引擎，也没有实现真正的地图渲染。成功签名只能证明原型可安装，不能证明三张地图已经在 iOS 对局中运行。


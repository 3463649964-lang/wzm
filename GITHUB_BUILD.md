# 上传到 GitHub 并云构建

## 方式一：网页上传

1. 在 GitHub 新建一个空仓库。
2. 解压 `WZM_iOS_Prototype.zip`。
3. 把解压后的文件和隐藏目录 `.github` 一起上传到仓库根目录。
4. 打开仓库的 Actions，选择 `iOS prototype build`，点击 `Run workflow`。
5. 构建完成后，在 Artifacts 下载 `WZMOfflinePrototype-simulator`。

## 方式二：Git 命令

```bash
git init
git add .
git commit -m "Add iOS offline prototype"
git branch -M main
git remote add origin https://github.com/ACCOUNT/REPOSITORY.git
git push -u origin main
```

推送后，Actions 会自动开始模拟器构建。当前工作流不读取签名密钥，产物用于验证 UI 和资源层。

## 真机签名

真机包需要 Apple Developer Team、开发证书和 provisioning profile。把证书和配置导入云端构建属于账号操作，必须由账号持有人完成。没有这些凭据时，工作流只生成未签名模拟器包。

## 凭据安全

不要把 Apple ID 密码、验证码、私钥或 provisioning profile 内容发到聊天中，也不要提交到 Git。真机签名时，在你自己的 GitHub 仓库 Secrets 中配置经过转换的签名材料，例如 `APPLE_TEAM_ID`、`IOS_P12_BASE64`、`IOS_P12_PASSWORD` 和 `IOS_PROVISION_PROFILE_BASE64`。这些值只由账号持有人在 GitHub 设置页填写。


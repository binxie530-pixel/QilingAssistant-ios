# 棋灵助手 iOS 云端构建基础工程

这是一个用于验证 Codemagic 云端 iOS 构建流程的 SwiftUI 基础工程。

## 当前包含
- SwiftUI 应用入口与五个基础标签页
- 本地棋谱名称保存、展示和删除
- XcodeGen 工程描述文件
- Codemagic 云端构建配置

## 当前未实现
- 棋盘网格定位与棋子识别
- 象棋规则引擎与 AI 模型
- ReplayKit 屏幕广播识别
- 跨应用悬浮窗和自动点击

## 云端构建说明
仓库根目录包含 `project.yml` 和 `codemagic.yaml`。Codemagic 在 macOS 构建机上安装 XcodeGen，生成 Xcode 工程，再执行未签名构建。

未签名构建产物不能直接安装到 iPhone。真实设备安装还需要符合 Apple 要求的签名与分发配置。

最低部署版本：iOS 17。

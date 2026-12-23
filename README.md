# 电池胶囊液态玻璃 / QPBatteryGlass

锁屏底部「电池状态」胶囊的液态玻璃背景（仿 iOS 26 Liquid Glass），只作用于电池胶囊，手电/相机按钮不受影响。

- 注入进程：`com.apple.springboard`
- 架构：thin arm64e（RootHide / Dopamine2，iOS 16.5）
- 渲染：私有 `CABackdropLayer` + `gaussianBlur`(5.0) + 白色 tint(α 0.12) + -45° 对角双高光 + 0.75pt 描边；圆角 25
- 隔离闸：只识别 `CSQuickPowerButton`，`CSQuickActionsButton` 绝不匹配
- 双向生效：跟随 `com.mtac.vitreux` 的 `quickActionEffects` 开关；关闭时反挂载并恢复原生叠层，监听 Darwin 通知 `com.mtac.vitreux/preferences.changed` 触发 reconcile
- 不链 CydiaSubstrate，纯 ObjC runtime；无日志、不写盘

## 编译

本地（Theos）：

```sh
make package FINALPACKAGE=1
```

CI：推送到 `main` 或手动 `workflow_dispatch`，GitHub Actions（macos-latest）自动编译、重签、按 RootHide 规范以 xz 打包 `iphoneos-arm64e` 的 deb，并解包复验后上传 artifact。

## 文件

| 文件 | 说明 |
| --- | --- |
| `QPBatteryGlass.m` | 主源码 |
| `QPBatteryGlass.plist` | MobileSubstrate 过滤器 |
| `Makefile` | Theos 构建参数 |
| `control` | deb 元数据（arm64e 单片 / xz 打包，作者：一个人的冬季） |

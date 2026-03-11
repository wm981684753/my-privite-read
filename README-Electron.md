# MyPrivateRead - Electron 版本

基于 Electron 的私密阅读浏览器，无需 Xcode 即可运行和打包。

## 快速开始

### 1. 安装依赖

```bash
npm install
```

### 2. 运行应用

```bash
npm start
```

### 3. 打包应用

```bash
npm run build
```

打包完成后，应用会在 `dist` 目录下：
- `MyPrivateRead-1.0.0.dmg` - DMG 安装包
- `MyPrivateRead-1.0.0-mac.zip` - ZIP 压缩包

双击 DMG 文件即可安装使用。

## 功能特性

- ✅ 内嵌浏览器，支持所有网页
- ✅ 透明度调节（30% - 100%）
- ✅ 前进/后退/刷新导航
- ✅ 地址栏自动补全 https://
- ✅ 实时显示当前网址

## 系统要求

- macOS 10.13 或更高版本
- Node.js 16.0 或更高版本

## 使用说明

1. 在地址栏输入网址（如 `apple.com`）
2. 点击"前往"或按回车键
3. 使用透明度滑块调节窗口透明度
4. 使用导航按钮浏览历史

## 技术栈

- Electron
- HTML/CSS/JavaScript
- Webview

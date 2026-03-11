# MyPrivateRead - 私密阅读浏览器

一个基于 Electron 的 macOS 桌面应用，支持透明窗口、老板键和自动隐藏功能。

## ⚠️ 首次安装必读

如果在其他 Mac 上打开应用时遇到"已损坏，无法打开"的错误，请查看：
- **用户**：[安装指南 INSTALL-GUIDE.md](./INSTALL-GUIDE.md)
- **开发者**：[开发者指南 README-Developer.md](./README-Developer.md)

## 功能特性

- ✅ 内嵌浏览器，可访问任意网页
- ✅ 实时调节窗口透明度（10% - 100%）
- ✅ 老板键快速隐藏（Control+Space）
- ✅ 自动隐藏模式（鼠标移开自动隐藏）
- ✅ 窗口置顶功能
- ✅ 简洁的地址栏和导航控制

## 构建步骤

### 安装依赖

```bash
npm install
```

### 开发模式运行

```bash
npm start
```

### 构建应用

```bash
npm run build
```

构建完成后，应用位于 `dist/` 目录。

## 使用说明

1. 启动应用后，在地址栏输入网址
2. 使用透明度滑块调节窗口透明度
3. 按 `Control+Space` 快速隐藏/显示窗口（老板键）
4. 开启"自动隐藏"后，鼠标移开窗口会自动隐藏
5. 开启"窗口置顶"让窗口始终在最前面

## 系统要求

- macOS 10.13 或更高版本
- Node.js 14.0 或更高版本

## 技术栈

- Electron
- HTML/CSS/JavaScript
- WebView

## 许可证

MIT License

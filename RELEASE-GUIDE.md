# 发布指南

## 方式一：使用脚本自动化（推荐）

### 1. 运行发布脚本

```bash
bash scripts/github-release.sh
```

脚本会自动：
- 构建应用
- 创建 Git Tag
- 推送到 GitHub
- 显示后续操作指引

### 2. 在 GitHub 上创建 Release

访问：`https://github.com/你的用户名/my-privite-read/releases/new`

1. 选择刚创建的 Tag（如 v1.0.0）
2. 填写 Release 标题和描述（脚本会提供模板）
3. 上传 `dist/MyPrivateRead-1.0.0-arm64.dmg` 文件
4. 点击 "Publish release"

---

## 方式二：手动发布

### 1. 构建应用

```bash
npm run build
```

### 2. 创建 Git Tag

```bash
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0
```

### 3. 在 GitHub 创建 Release

1. 访问项目的 Releases 页面
2. 点击 "Draft a new release"
3. 选择 Tag: v1.0.0
4. 填写标题: MyPrivateRead v1.0.0
5. 填写描述（参考下方模板）
6. 上传 DMG 文件
7. 发布

---

## Release 描述模板

```markdown
## 🎉 MyPrivateRead v1.0.0

私密阅读浏览器 - 让你的浏览更加隐私和自由

### ✨ 主要功能

- 🔍 **透明窗口** - 10%-100% 可调节透明度
- ⌨️ **老板键** - Control+Space 快速隐藏/显示
- 👁️ **自动隐藏** - 鼠标移开自动隐藏窗口
- 📌 **窗口置顶** - 始终保持在最上层
- 💻 **伪装模式** - 一键切换到代码界面
- 🔇 **自动静音** - 网页自动静音
- 📚 **书签管理** - 快速访问常用网站

### 📥 安装方法

#### macOS (Apple Silicon)

1. 下载 `MyPrivateRead-1.0.0-arm64.dmg`
2. 双击打开 DMG 文件
3. 将应用拖到"应用程序"文件夹
4. 打开"终端"，执行以下命令移除隔离属性：
   ```bash
   xattr -cr /Applications/MyPrivateRead.app
   ```
5. 启动应用

### 🎮 快捷键

- `Control + 空格` - 老板键（隐藏/显示窗口）
- `Esc` - 切换伪装模式

### 📝 更新日志

- 初始版本发布
- 支持透明窗口浏览
- 支持老板键快速隐藏
- 支持自动隐藏模式
- 内置书签管理

### 🐛 已知问题

- 首次启动需要移除隔离属性
- 仅支持 macOS Apple Silicon (M1/M2/M3)
```

---

## 版本号管理

修改 `package.json` 中的版本号：

```json
{
  "version": "1.0.0"
}
```

---

## 注意事项

1. ✅ 确保所有更改已提交
2. ✅ 更新版本号
3. ✅ 测试构建是否成功
4. ✅ DMG 文件可以正常安装
5. ✅ 填写完整的 Release 说明

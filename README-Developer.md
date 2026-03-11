# 开发者指南 - 代码签名与分发

## 问题说明

在其他 Mac 上打开应用时出现"已损坏"错误，是因为应用未经过代码签名和公证。

## 解决方案

### 选项 1：禁用签名检查（开发/测试用）

已在 `package.json` 中配置：

```json
"mac": {
  "identity": null,
  "hardenedRuntime": false,
  "gatekeeperAssess": false
}
```

用户需要使用以下命令移除隔离属性：
```bash
xattr -cr /Applications/MyPrivateRead.app
```

### 选项 2：完整的代码签名流程（生产环境）

#### 1. 加入 Apple Developer Program

- 访问 https://developer.apple.com/programs/
- 费用：$99/年
- 获得开发者证书

#### 2. 安装开发者证书

```bash
# 查看可用证书
security find-identity -v -p codesigning

# 应该看到类似输出：
# 1) XXXXXXXXXX "Developer ID Application: Your Name (TEAM_ID)"
```

#### 3. 配置 package.json

```json
{
  "build": {
    "appId": "com.myprivateread.app",
    "productName": "MyPrivateRead",
    "mac": {
      "category": "public.app-category.utilities",
      "target": ["dmg"],
      "hardenedRuntime": true,
      "gatekeeperAssess": false,
      "entitlements": "build/entitlements.mac.plist",
      "entitlementsInherit": "build/entitlements.mac.plist",
      "identity": "Developer ID Application: Your Name (TEAM_ID)"
    },
    "afterSign": "scripts/notarize.js"
  }
}
```

#### 4. 创建 Entitlements 文件

创建 `build/entitlements.mac.plist`：

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>com.apple.security.cs.allow-jit</key>
  <true/>
  <key>com.apple.security.cs.allow-unsigned-executable-memory</key>
  <true/>
  <key>com.apple.security.cs.disable-library-validation</key>
  <true/>
</dict>
</plist>
```

#### 5. 配置公证脚本

安装依赖：
```bash
npm install electron-notarize --save-dev
```

创建 `scripts/notarize.js`：

```javascript
const { notarize } = require('electron-notarize');

exports.default = async function notarizing(context) {
  const { electronPlatformName, appOutDir } = context;
  if (electronPlatformName !== 'darwin') {
    return;
  }

  const appName = context.packager.appInfo.productFilename;

  return await notarize({
    appBundleId: 'com.myprivateread.app',
    appPath: `${appOutDir}/${appName}.app`,
    appleId: process.env.APPLE_ID,
    appleIdPassword: process.env.APPLE_ID_PASSWORD,
    teamId: process.env.APPLE_TEAM_ID
  });
};
```

#### 6. 设置环境变量

```bash
export APPLE_ID="your-apple-id@example.com"
export APPLE_ID_PASSWORD="app-specific-password"
export APPLE_TEAM_ID="YOUR_TEAM_ID"
```

生成 App-Specific Password：
1. 访问 https://appleid.apple.com
2. 登录你的 Apple ID
3. 在"安全"部分生成 App-Specific Password

#### 7. 构建和公证

```bash
npm run build
```

构建过程会自动：
1. 编译应用
2. 使用证书签名
3. 提交到 Apple 进行公证
4. 将公证票据附加到应用

### 选项 3：自签名证书（仅限本地测试）

```bash
# 创建自签名证书
security create-keychain -p password build.keychain
security default-keychain -s build.keychain
security unlock-keychain -p password build.keychain

# 生成证书
security import cert.p12 -k build.keychain -P cert_password -T /usr/bin/codesign

# 签名应用
codesign --deep --force --verbose --sign "Developer ID Application" MyPrivateRead.app
```

## 快速对比

| 方案 | 成本 | 用户体验 | 适用场景 |
|------|------|----------|----------|
| 禁用签名 | 免费 | 需要手动操作 | 开发/内部测试 |
| 完整签名+公证 | $99/年 | 无缝安装 | 公开分发 |
| 自签名 | 免费 | 仅限本机 | 本地开发 |

## 推荐流程

1. **开发阶段**：使用选项 1（禁用签名）
2. **内部测试**：提供 `INSTALL-GUIDE.md` 给测试人员
3. **公开发布**：使用选项 2（完整签名+公证）

## 常见问题

### Q: 可以只签名不公证吗？
A: 可以，但 macOS 10.15+ 仍会显示警告。完整公证才能无缝安装。

### Q: 公证需要多久？
A: 通常 5-15 分钟，Apple 会发送邮件通知结果。

### Q: 证书过期怎么办？
A: 需要续费 Apple Developer Program 并更新证书。

## 参考资源

- [Electron 代码签名文档](https://www.electronjs.org/docs/latest/tutorial/code-signing)
- [Apple 公证指南](https://developer.apple.com/documentation/security/notarizing_macos_software_before_distribution)
- [electron-builder 配置](https://www.electron.build/configuration/mac)

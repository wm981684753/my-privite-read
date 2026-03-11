#!/bin/bash

# GitHub Release 发布脚本
# 用于构建应用并创建 GitHub Release

set -e

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 读取版本号
VERSION=$(node -p "require('./package.json').version")
APP_NAME="MyPrivateRead"

echo -e "${GREEN}🚀 开始创建 GitHub Release v${VERSION}${NC}"
echo ""

# 1. 检查是否有未提交的更改
if [[ -n $(git status -s) ]]; then
  echo -e "${YELLOW}⚠️  警告: 有未提交的更改${NC}"
  git status -s
  read -p "是否继续? (y/n) " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 1
  fi
fi

# 2. 构建应用
echo -e "${GREEN}📦 构建应用...${NC}"
npm run build

# 3. 检查构建产物
if [ ! -f "dist/${APP_NAME}-${VERSION}-arm64.dmg" ]; then
  echo -e "${RED}❌ 错误: 找不到 DMG 文件${NC}"
  exit 1
fi

# 4. 创建 Git Tag
echo -e "${GREEN}🏷️  创建 Git Tag v${VERSION}...${NC}"
if git rev-parse "v${VERSION}" >/dev/null 2>&1; then
  echo -e "${YELLOW}⚠️  Tag v${VERSION} 已存在，跳过创建${NC}"
else
  git tag -a "v${VERSION}" -m "Release v${VERSION}"
  echo -e "${GREEN}✅ Tag 创建成功${NC}"
fi

# 5. 推送到 GitHub
echo -e "${GREEN}📤 推送代码和 Tag 到 GitHub...${NC}"
git push origin main
git push origin "v${VERSION}"

echo ""
echo -e "${GREEN}✅ 构建完成！${NC}"
echo ""
echo -e "${YELLOW}📋 下一步操作：${NC}"
echo ""
echo "1. 访问 GitHub Releases 页面："
echo "   https://github.com/你的用户名/${APP_NAME}/releases/new"
echo ""
echo "2. 选择刚创建的 Tag: v${VERSION}"
echo ""
echo "3. 填写 Release 信息："
echo "   - 标题: MyPrivateRead v${VERSION}"
echo "   - 描述: 参考下方模板"
echo ""
echo "4. 上传以下文件："
echo "   - dist/${APP_NAME}-${VERSION}-arm64.dmg"
echo ""
echo "5. 点击 'Publish release'"
echo ""
echo -e "${YELLOW}📝 Release 描述模板：${NC}"
echo ""
cat << 'EOF'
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

### 💬 反馈与支持

如有问题或建议，请提交 Issue。
EOF
echo ""
echo -e "${GREEN}🎊 准备就绪！现在可以去 GitHub 创建 Release 了${NC}"

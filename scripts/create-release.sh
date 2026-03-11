#!/bin/bash

# MyPrivateRead 发布脚本
# 用于创建包含安装指南的发布包

set -e

echo "🚀 开始创建发布包..."

# 1. 构建应用
echo "📦 构建应用..."
npm run build

# 2. 创建发布目录
RELEASE_DIR="release"
rm -rf "$RELEASE_DIR"
mkdir -p "$RELEASE_DIR"

# 3. 复制 DMG
echo "📋 复制安装文件..."
cp dist/*.dmg "$RELEASE_DIR/"

# 4. 复制安装指南
cp QUICK-INSTALL.md "$RELEASE_DIR/安装说明.md"
cp INSTALL-GUIDE.md "$RELEASE_DIR/详细安装指南.md"

# 5. 创建 README
cat > "$RELEASE_DIR/README.txt" << 'EOF'
MyPrivateRead - 私密阅读浏览器
================================

📦 安装步骤：
1. 双击 .dmg 文件
2. 将应用拖到"应用程序"文件夹
3. 打开"终端"，执行：
   xattr -cr /Applications/MyPrivateRead.app
4. 启动应用

详细说明请查看"安装说明.md"

功能特性：
- 透明窗口（10%-100%）
- 老板键（Control+Space）
- 自动隐藏模式
- 窗口置顶

问题反馈：[你的联系方式]
EOF

# 6. 创建压缩包
echo "🗜️  创建压缩包..."
cd "$RELEASE_DIR"
zip -r "../MyPrivateRead-v1.0.0-macOS.zip" .
cd ..

echo "✅ 发布包创建完成！"
echo ""
echo "📦 发布文件："
echo "   - MyPrivateRead-v1.0.0-macOS.zip"
echo ""
echo "📤 现在可以分享这个 zip 文件了！"
echo "   用户解压后会看到安装说明。"

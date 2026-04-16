#!/bin/bash
# 用法: ./install.sh [v1|v2] [目標專案路徑]

VERSION=$1
TARGET=$2

if [[ "$VERSION" != "v1" && "$VERSION" != "v2" ]]; then
    echo -e "\n===============================================\n"

    echo "使用範例: ./install.sh v2 ~/projects/my-new-app"
    echo -e "\n===============================================\n"
    exit 1
fi

# 設定來源路徑
DEV_SKILL="memoir-driven-dev"
TEST_SKILL="memoir-to-test"
if [ "$VERSION" == "v2" ]; then
    DEV_SKILL="memoir-driven-dev-v2"
    TEST_SKILL="memoir-to-test-v2"
fi

# 執行安裝
mkdir -p "$TARGET/.opencode/skills"
cp -r "$DEV_SKILL" "$TARGET/.opencode/skills/"
cp -r "$TEST_SKILL" "$TARGET/.opencode/skills/"
cp run_all_tests.sh "$TARGET/"

# 初始化 MEMOIR.md (從該版本的模板複製)
cp "$DEV_SKILL/MEMOIR_TEMPLATE.md" "$TARGET/MEMOIR.md"

echo "✨ MDD $VERSION 框架已安裝至 $TARGET"

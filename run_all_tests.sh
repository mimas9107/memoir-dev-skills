#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "========================================"
echo "   MEMOIR.md 合約驗證 & 專案進度報告"
echo "========================================"
echo ""

TOTAL_ITEMS=$(ls verify_*.py 2>/dev/null | wc -l)
PASSED=0
FAILED=0

run_test() {
    local test_file="$1"
    local test_name="$2"
    echo "▶ 測試: $test_name"
    if python3 "$test_file" > /dev/null 2>&1; then
        PASSED=$((PASSED + 1))
        echo "  ✅PASS"
    else
        FAILED=$((FAILED + 1))
        echo "  ❌FAIL"
    fi
    echo ""
}

echo "=== 合約驗證 ==="
for vf in verify_*.py; do
    name="${vf#verify_}"
    name="${name%.py}"
    run_test "$vf" "$name.py"
done

echo "========================================"
echo "   專案完成進度"
echo "========================================"

COMPLETED=$PASSED
PENDING_ITEMS=$((TOTAL_ITEMS - COMPLETED))

PERCENT=$((COMPLETED * 100 / TOTAL_ITEMS))

echo "總項目數: $TOTAL_ITEMS"
echo "已完成:   $COMPLETED"
echo "待完成:   $PENDING_ITEMS"
echo ""
echo "完成進度: $PERCENT%"

if [ $PENDING_ITEMS -gt 0 ]; then
    echo ""
    echo "未完成項目:"
    grep -E "^\s*-\s*\[" MEMOIR.md | grep -v "\[x\]" | sed 's/^/\t- /'
fi

echo ""
if [ $PERCENT -eq 100 ]; then
    echo "🎉 專案已完成！"
elif [ $PERCENT -ge 80 ]; then
    echo "🚀 進展順利！"
elif [ $PERCENT -ge 50 ]; then
    echo "🔧 繼續努力！"
else
    echo "📝 初期階段"
fi

echo "========================================"

if [ $FAILED -gt 0 ]; then
    exit 1
fi
exit 0
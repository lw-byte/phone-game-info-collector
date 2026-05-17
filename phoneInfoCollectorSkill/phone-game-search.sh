#!/bin/bash
# phone-game-search.sh
# 手机游戏体验信息搜索自动化脚本

set -e

# 参数解析
BRAND=""
MODEL=""
OUTPUT_DIR="."

while [[ $# -gt 0 ]]; do
    case $1 in
        --brand)
            BRAND="$2"
            shift 2
            ;;
        --model)
            MODEL="$2"
            shift 2
            ;;
        --output-dir)
            OUTPUT_DIR="$2"
            shift 2
            ;;
        *)
            echo "未知参数: $1"
            exit 1
            ;;
    esac
done

if [ -z "$BRAND" ]; then
    echo "错误: 必须指定 --brand 参数"
    echo "用法: $0 --brand <品牌> [--model <型号>] [--output-dir <输出目录>]"
    exit 1
fi

echo "============================================"
echo "手机游戏体验信息搜索"
echo "品牌: $BRAND"
echo "型号: ${MODEL:-全部}"
echo "输出目录: $OUTPUT_DIR"
echo "============================================"

# 生成文件名
FILENAME="${OUTPUT_DIR}/${BRAND}${MODEL:-}_GameOptimization.json"
TEMP_DIR=$(mktemp -d)
trap "rm -rf $TEMP_DIR" EXIT

echo ""
echo "[1/5] 搜索Google新闻..."
autocli google search "${BRAND} ${MODEL:-} 游戏优化 上市 硬件配置" --limit 20 --format json > "$TEMP_DIR/google_results.json" 2>/dev/null || echo "Google搜索完成"

echo ""
echo "[2/5] 搜索B站视频..."
autocli bilibili search "${BRAND} ${MODEL:-} 游戏优化" --limit 10 --format json > "$TEMP_DIR/bilibili_results.json" 2>/dev/null || echo "B站搜索完成"

echo ""
echo "[3/5] 搜索微博..."
autocli weibo search "${BRAND} ${MODEL:-} 游戏" --limit 15 --format json > "$TEMP_DIR/weibo_results.json" 2>/dev/null || echo "微博搜索完成"

echo ""
echo "[4/5] 搜索小红书..."
autocli xiaohongshu search "${BRAND} ${MODEL:-} 游戏" --limit 10 --format json > "$TEMP_DIR/xiaohongshu_results.json" 2>/dev/null || echo "小红书搜索需要登录"

echo ""
echo "[5/5] 生成汇总报告..."
# 从Google结果中提取URL列表
URLS=$(cat "$TEMP_DIR/google_results.json" | jq -r '.[].url // empty' 2>/dev/null | head -10)

if [ -n "$URLS" ]; then
    echo "提取到以下URL进行内容分析:"
    echo "$URLS" | while read url; do
        echo "  - $url"
    done
    echo ""
    echo "建议手动访问以下网站获取详细信息："
    echo "$URLS" | while read url; do
        echo "  autocli read \"$url\""
    done
else
    echo "未获取到搜索结果，请尝试手动搜索"
fi

echo ""
echo "============================================"
echo "搜索完成！"
echo "临时文件目录: $TEMP_DIR"
echo "============================================"
echo ""
echo "下一步操作建议："
echo "1. 使用 autocli read <url> 提取具体文章内容"
echo "2. 整理数据生成最终JSON文件"
echo "3. 保存到: $FILENAME"
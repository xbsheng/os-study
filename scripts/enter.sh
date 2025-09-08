#!/bin/bash

# 进入开发容器脚本
echo "🚪 进入OS开发容器..."

# 检查容器是否运行
if ! docker-compose ps | grep -q "Up"; then
    echo "❌ 容器未运行，请先启动容器："
    echo "   ./scripts/start.sh"
    exit 1
fi

# 进入容器
echo "📦 进入Ubuntu x86开发容器..."
docker-compose exec ubuntu-dev bash

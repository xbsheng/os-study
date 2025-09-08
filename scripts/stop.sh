#!/bin/bash

# 停止OS开发环境脚本
echo "🛑 停止OS开发环境..."

# 停止并删除容器
docker-compose down

echo "✅ 环境已停止"

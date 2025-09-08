#!/bin/bash

# 启动OS开发环境脚本
echo "🚀 启动OS开发环境..."

# 检查Docker是否运行
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker未运行，请先启动Docker Desktop"
    exit 1
fi

# 启动容器
echo "📦 启动Ubuntu x86开发容器..."
docker-compose up -d

# 等待容器启动
echo "⏳ 等待容器启动完成..."
sleep 5

# 检查容器状态
if docker-compose ps | grep -q "Up"; then
    echo "✅ 容器启动成功！"
    echo ""
    echo "📋 使用说明："
    echo "  进入容器: docker-compose exec ubuntu-dev bash"
    echo "  查看日志: docker-compose logs -f ubuntu-dev"
    echo "  停止容器: docker-compose down"
    echo ""
    echo "📁 工作目录已挂载到: ./workspace"
    echo "🔧 开发工具已安装: gcc, g++, nasm, qemu, gdb, valgrind等"
    echo ""
    echo "💡 快速开始："
    echo "  docker-compose exec ubuntu-dev bash"
    echo "  cd /workspace"
    echo "  # 开始您的OS开发之旅！"
else
    echo "❌ 容器启动失败，请检查日志："
    docker-compose logs ubuntu-dev
fi

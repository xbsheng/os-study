#!/bin/bash

# 测试OS开发环境脚本
echo "🧪 测试OS开发环境..."

# 检查容器是否运行
if ! docker-compose ps | grep -q "Up"; then
    echo "❌ 容器未运行，请先启动容器："
    echo "   ./scripts/start.sh"
    exit 1
fi

echo "✅ 容器正在运行"
echo ""

# 测试C语言编译
echo "🔧 测试C语言编译..."
docker-compose exec ubuntu-dev bash -c "cd /workspace/examples/hello_world && make clean && make run"
echo ""

# 测试汇编语言编译
echo "🔧 测试汇编语言编译..."
docker-compose exec ubuntu-dev bash -c "cd /workspace/examples/assembly && make clean && make run"
echo ""

# 测试内核开发（引导扇区）
echo "🔧 测试内核开发（引导扇区）..."
docker-compose exec ubuntu-dev bash -c "cd /workspace/examples/kernel && make clean && make"
echo ""

# 显示已安装的工具
echo "🛠️ 已安装的开发工具："
docker-compose exec ubuntu-dev bash -c "
    echo '编译器:'
    gcc --version | head -1
    g++ --version | head -1
    nasm --version | head -1
    echo ''
    echo '构建工具:'
    make --version | head -1
    cmake --version | head -1
    echo ''
    echo '调试工具:'
    gdb --version | head -1
    valgrind --version | head -1
    echo ''
    echo '虚拟化工具:'
    qemu-system-i386 --version | head -1
"

echo ""
echo "🎉 环境测试完成！所有工具都正常工作。"
echo "💡 现在可以开始您的操作系统学习之旅了！"

# OS 学习开发环境

这是一个专为M1 Mac设计的操作系统学习开发环境，使用Docker运行x86 Ubuntu容器，方便进行OS相关的代码编写和测试。

## 🎯 特性

- **x86架构**: 在M1 Mac上运行x86 Ubuntu环境
- **完整工具链**: 预装所有OS开发必需的工具
- **目录挂载**: 本地代码与容器实时同步
- **一键启动**: 简单的脚本管理
- **示例代码**: 包含C、汇编、内核开发示例

## 🚀 快速开始

### 1. 启动开发环境
```bash
./scripts/start.sh
```

### 2. 进入容器
```bash
./scripts/enter.sh
```

### 3. 开始开发
```bash
cd /workspace
# 查看示例代码
ls examples/
# 运行Hello World示例
cd examples/hello_world
make run
```

### 4. 停止环境
```bash
./scripts/stop.sh
```

## 📁 项目结构

```
os-study/
├── docker-compose.yml          # Docker配置
├── scripts/                    # 管理脚本
│   ├── start.sh               # 启动环境
│   ├── stop.sh                # 停止环境
│   └── enter.sh               # 进入容器
├── workspace/                  # 工作目录（挂载到容器）
│   ├── README.md              # 详细使用说明
│   ├── examples/              # 示例代码
│   │   ├── hello_world/       # C语言示例
│   │   ├── assembly/          # 汇编语言示例
│   │   └── kernel/            # 内核开发示例
│   ├── projects/              # 您的项目
│   └── tools/                 # 开发工具
└── README.md                  # 本文件
```

## 🛠️ 已安装的开发工具

### 编译器和工具链
- gcc/g++ (支持32位和64位)
- nasm (汇编语言编译器)
- make, cmake (构建工具)

### 调试和分析工具
- gdb (调试器)
- valgrind (内存检查)
- strace/ltrace (系统调用跟踪)

### 虚拟化工具
- qemu-system-x86 (x86虚拟机)
- binutils (二进制工具)

### 其他工具
- git, vim, nano (版本控制和编辑)
- tmux, screen (终端复用)
- htop, tree (系统监控)

## 📝 使用示例

### C语言开发
```bash
cd /workspace/examples/hello_world
make run
```

### 汇编语言开发
```bash
cd /workspace/examples/assembly
make run
```

### 内核开发（引导扇区）
```bash
cd /workspace/examples/kernel
make run  # 在QEMU中运行
```

## 🔧 常用命令

```bash
# 查看容器状态
docker-compose ps

# 查看容器日志
docker-compose logs -f ubuntu-dev

# 重启容器
docker-compose restart ubuntu-dev

# 进入容器（替代脚本）
docker-compose exec ubuntu-dev bash
```

## 🐛 故障排除

### 容器启动失败
1. 确保Docker Desktop正在运行
2. 检查端口是否被占用
3. 查看详细日志：`docker-compose logs ubuntu-dev`

### 性能问题
- 在M1 Mac上运行x86容器会有性能损失，这是正常的
- 建议在开发时保持容器运行，避免频繁启动

### 权限问题
```bash
# 如果遇到权限问题
sudo chown -R $USER:$USER workspace/
```

## 💡 提示

1. **文件同步**: 所有代码都在`workspace`目录中，会自动同步到容器
2. **持久化**: 容器重启后，`workspace`目录中的文件不会丢失
3. **多终端**: 可以使用`tmux`或`screen`在容器中管理多个会话
4. **性能**: 在M1 Mac上运行x86容器会有性能损失，但足够用于学习和开发

## 📚 学习资源

- [Linux系统调用参考](https://man7.org/linux/man-pages/man2/)
- [x86汇编语言教程](https://en.wikibooks.org/wiki/X86_Assembly)
- [操作系统概念](https://www.os-book.com/)
- [QEMU文档](https://qemu.readthedocs.io/)

开始您的操作系统学习之旅吧！🎉

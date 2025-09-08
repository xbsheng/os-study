# OS 学习开发环境

这是一个用于操作系统学习和开发的Ubuntu x86环境，运行在Docker容器中。

## 🚀 快速开始

### 1. 启动环境
```bash
# 在项目根目录执行
./scripts/start.sh
```

### 2. 进入容器
```bash
./scripts/enter.sh
```

### 3. 停止环境
```bash
./scripts/stop.sh
```

## 📁 目录结构

```
workspace/
├── README.md           # 本文件
├── examples/           # 示例代码
│   ├── hello_world/    # Hello World示例
│   ├── assembly/       # 汇编语言示例
│   └── kernel/         # 内核开发示例
├── projects/           # 您的项目
└── tools/             # 开发工具和脚本
```

## 🛠️ 已安装的开发工具

### 编译器和工具链
- **gcc/g++**: C/C++编译器
- **nasm**: 汇编语言编译器
- **make**: 构建工具
- **cmake**: 跨平台构建系统

### 调试和分析工具
- **gdb**: GNU调试器
- **valgrind**: 内存检查工具
- **strace**: 系统调用跟踪
- **ltrace**: 库调用跟踪

### 虚拟化工具
- **qemu-system-x86**: x86虚拟机
- **binutils**: 二进制工具集

### 其他工具
- **git**: 版本控制
- **vim/nano**: 文本编辑器
- **tmux/screen**: 终端复用器
- **htop**: 系统监控
- **tree**: 目录树显示

## 📝 使用示例

### 编译C程序
```bash
# 进入容器后
cd /workspace
echo '#include <stdio.h>
int main() {
    printf("Hello, OS World!\\n");
    return 0;
}' > hello.c

gcc -o hello hello.c
./hello
```

### 汇编语言开发
```bash
# 创建汇编文件
echo 'section .text
global _start
_start:
    mov eax, 4      ; sys_write
    mov ebx, 1      ; stdout
    mov ecx, msg    ; message
    mov edx, len    ; length
    int 0x80        ; system call
    
    mov eax, 1      ; sys_exit
    mov ebx, 0      ; exit code
    int 0x80        ; system call

section .data
msg db "Hello from Assembly!", 0xa
len equ $ - msg' > hello.asm

# 编译和链接
nasm -f elf32 hello.asm
ld -m elf_i386 -o hello hello.o
./hello
```

### 使用QEMU测试
```bash
# 创建简单的引导扇区
echo 'BITS 16
start:
    mov si, msg
    mov ah, 0x0E
.loop:
    lodsb
    cmp al, 0
    je halt
    int 0x10
    jmp .loop
halt:
    hlt
msg: db "Hello from Boot Sector!", 0

times 510-($-$$) db 0
dw 0xAA55' > boot.asm

# 编译并运行
nasm -f bin boot.asm -o boot.bin
qemu-system-i386 -fda boot.bin
```

## 🔧 常用命令

### Docker相关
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

### 开发相关
```bash
# 编译32位程序
gcc -m32 -o program program.c

# 调试程序
gdb ./program

# 内存检查
valgrind --leak-check=full ./program

# 系统调用跟踪
strace ./program
```

## 📚 学习资源

- [Linux系统调用参考](https://man7.org/linux/man-pages/man2/)
- [x86汇编语言教程](https://en.wikibooks.org/wiki/X86_Assembly)
- [操作系统概念](https://www.os-book.com/)
- [QEMU文档](https://qemu.readthedocs.io/)

## 🐛 故障排除

### 容器启动失败
1. 确保Docker Desktop正在运行
2. 检查端口是否被占用
3. 查看详细日志：`docker-compose logs ubuntu-dev`

### 权限问题
```bash
# 如果遇到权限问题，可以重新设置
sudo chown -R $USER:$USER workspace/
```

### 网络问题
```bash
# 如果网络有问题，可以尝试重启Docker网络
docker network prune
```

## 💡 提示

1. **性能优化**: 在M1 Mac上运行x86容器会有性能损失，这是正常的
2. **文件同步**: 所有代码都在`workspace`目录中，会自动同步到容器
3. **持久化**: 容器重启后，`workspace`目录中的文件不会丢失
4. **多终端**: 可以使用`tmux`或`screen`在容器中管理多个会话

开始您的操作系统学习之旅吧！🎉

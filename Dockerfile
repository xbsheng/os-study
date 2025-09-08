FROM ubuntu:22.04

# 设置环境变量
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Shanghai

# 更新软件源并安装开发工具
RUN apt-get update && \
    apt-get install -y \
        build-essential \
        gcc \
        g++ \
        make \
        cmake \
        git \
        vim \
        nano \
        curl \
        wget \
        gdb \
        valgrind \
        strace \
        ltrace \
        qemu-system-x86 \
        nasm \
        binutils \
        gcc-multilib \
        g++-multilib \
        libc6-dev-i386 \
        linux-headers-generic \
        python3 \
        python3-pip \
        tmux \
        screen \
        htop \
        tree \
        unzip \
        zip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 设置工作目录
WORKDIR /workspace

# 保持容器运行
CMD ["tail", "-f", "/dev/null"]

FROM ubuntu:16.04

RUN apt-get update && apt-get install -y \
    make \
    gcc-multilib \
    qemu-system-x86 \
    git \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /opt
RUN git clone https://github.com/mit-pdos/xv6-public.git xv6

WORKDIR /opt/xv6
CMD ["/bin/bash"]

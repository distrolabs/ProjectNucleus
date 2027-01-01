FROM ghcr.io/arctinelabs/arctineos:latest

RUN printf '[sysroot]\nreadonly = true\n' \
    > /usr/lib/ostree/prepare-root.conf && \
    dracut --force "$(find /usr/lib/modules -maxdepth 1 -type d | grep -v -E "*.img" | tail -n 1)/initramfs.img"

RUN bootc container lint

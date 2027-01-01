FROM ghcr.io/arctinelabs/arctineos:latest

RUN printf '[sysroot]\nreadonly = true\n' \
    > /usr/lib/ostree/prepare-root.conf && \
    dracut --force "$(find /usr/lib/modules -maxdepth 1 -type d | grep -v -E "*.img" | tail -n 1)/initramfs.img"



LABEL \
    org.opencontainers.image.title="ProjectNucleus" \
    org.opencontainers.image.description="ProjectNucleus - simple, opinionated, easy (ArctineOS on OSTree)" \
    org.opencontainers.image.url="https://github.com/distrolabs/ProjectNucleus" \
    org.opencontainers.image.source="https://github.com/distrolabs/ProjectNucleus" \
    org.opencontainers.image.licenses="GPL-3.0-or-later" \
    containers.bootc="1"

RUN bootc container lint

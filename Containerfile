FROM ghcr.io/arctinelabs/arctineos:latest

RUN sed -i \
    -e 's/^NAME=.*/NAME="ProjectNucleus"/' \
    -e 's/^PRETTY_NAME=.*/PRETTY_NAME="ProjectNucleus 27"/' \
    -e 's|^HOME_URL=.*|HOME_URL="https://github.com/distrolabs/ProjectNucleus"|' \
    -e 's|^SUPPORT_URL=.*|SUPPORT_URL="https://github.com/distrolabs/ProjectNucleus/issues"|' \
    -e 's|^BUG_REPORT_URL=.*|BUG_REPORT_URL="https://github.com/distrolabs/ProjectNucleus/issues"|' \
    /etc/os-release && \
    sed -i \
    -e '/^CODENAME=/d' \
    -e '/^IMAGE_VERSION=/d' \
    -e '/^VERSION_ID=/d' \
    /etc/os-release && \
    sed -i \
    's|https://arctine.rootsource.cc/OS|https://github.com/distrolabs/ProjectNucleus|' \
    /usr/lib/centrum/python/main.py && \
    printf '[sysroot]\nreadonly = true\n' \
    > /usr/lib/ostree/prepare-root.conf && \
    printf 'reproducible=yes\nhostonly=no\ncompress=zstd\nadd_dracutmodules+=" bootc ostree "' \
    | tee "/usr/lib/dracut/dracut.conf.d/30-bootcrew-bootc-container-build.conf" && \
    dracut --force "$(find /usr/lib/modules -maxdepth 1 -type d | grep -v -E "*.img" | tail -n 1)/initramfs.img"

LABEL \
    org.opencontainers.image.title="ProjectNucleus" \
    org.opencontainers.image.description="ProjectNucleus - simple, opinionated, easy (ArctineOS on OSTree)" \
    org.opencontainers.image.url="https://github.com/distrolabs/ProjectNucleus" \
    org.opencontainers.image.source="https://github.com/distrolabs/ProjectNucleus" \
    org.opencontainers.image.licenses="GPL-3.0-or-later" \
    containers.bootc="1"

RUN bootc container lint

# Allow build scripts to be referenced without being copied into the final image
FROM scratch AS ctx
COPY build_files /
COPY system_files /system_files

COPY --from=ghcr.io/projectbluefin/common:latest /system_files /system_files
COPY --from=ghcr.io/ublue-os/brew:latest /system_files /system_files

# Base Image
FROM ghcr.io/ublue-os/base-main:latest

### [IM]MUTABLE /opt
RUN rm /opt && mkdir /opt

### MODIFICATIONS
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    /ctx/build.sh

### LINTING
RUN bootc container lint

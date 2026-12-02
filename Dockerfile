FROM docker.io/library/node:26.13.1-alpine3.24@sha256:6bd9ab43c0ec0190ca7b2d193906cb8b7edf6e7f4afa43ddeccd6452710bffb5

# renovate: datasource=repology depName=alpine_3_24/bash versioning=loose
ENV BASH_VERSION="5.3.9-r1"

# renovate: datasource=repology depName=alpine_3_24/busybox versioning=loose
ENV BUSYBOX_VERSION="1.37.0-r32"

# renovate: datasource=repology depName=alpine_3_24/busybox-binsh versioning=loose
ENV BUSYBOX_BINSH_VERSION="1.37.0-r32"

# renovate: datasource=repology depName=alpine_3_24/curl versioning=loose
ENV CURL_VERSION="8.23.0-r0"

# renovate: datasource=repology depName=alpine_3_24/git versioning=loose
ENV GIT_VERSION="2.54.1-r0"

# renovate: datasource=repology depName=alpine_3_24/gnupg versioning=loose
ENV GNUPG_VERSION="2.4.9-r1"

# renovate: datasource=repology depName=alpine_3_24/libssl3 versioning=loose
ENV LIBSSL3_VERSION="3.5.10-r0"

# renovate: datasource=repology depName=alpine_3_24/musl versioning=loose
ENV MUSL_VERSION="1.2.6-r3"

# renovate: datasource=repology depName=alpine_3_24/musl-utils versioning=loose
ENV MUSL_UTILS_VERSION="1.2.6-r3"

# renovate: datasource=repology depName=alpine_3_24/openssh versioning=loose
ENV OPENSSH_VERSION="10.3_p1-r2"

# renovate: datasource=repology depName=alpine_3_24/ssl_client versioning=loose
ENV SSL_CLIENT_VERSION="1.37.0-r32"

# renovate: datasource=repology depName=alpine_3_24/zlib versioning=loose
ENV ZLIB_VERSION="1.4-r0"

RUN apk update && \
    apk add --no-cache \
    bash="${BASH_VERSION}" \
    busybox="${BUSYBOX_VERSION}" \
    busybox-binsh="${BUSYBOX_BINSH_VERSION}" \
    curl="${CURL_VERSION}" \
    git="${GIT_VERSION}" \
    gnupg="${GNUPG_VERSION}" \
    libssl3="${LIBSSL3_VERSION}" \
    musl="${MUSL_VERSION}" \
    musl-utils="${MUSL_UTILS_VERSION}" \
    openssh="${OPENSSH_VERSION}" \
    ssl_client="${SSL_CLIENT_VERSION}" \
    zlib="${ZLIB_VERSION}"

WORKDIR /app

USER node

COPY --chown=node release-it-entrypoint.sh /usr/local/bin/release-it-containerized

ARG REPO=https://github.com/juancarlosjr97/release-it-containerized
ARG VERSION=dev

LABEL org.opencontainers.image.authors="Juan Carlos Blanco Delgado" \
      org.opencontainers.image.annotations.documentation="https://github.com/opencontainers/image-spec/blob/v1.1.1/annotations.md" \
      org.opencontainers.image.description="A containerized version of release-it that runs in any environment without requiring a Node.js installation" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.source="${REPO}" \
      org.opencontainers.image.title="Release It Containerized" \
      org.opencontainers.image.version="${VERSION}"

ENTRYPOINT ["release-it-containerized"]

CMD ["sh"]

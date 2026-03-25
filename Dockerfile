# syntax=docker/dockerfile:1

FROM ghcr.io/linuxserver/baseimage-selkies:debiantrixie

ENV VERSION_115="36.0.0"
LABEL maintainer="micah"

# title
ENV TITLE="115"
# 设置库路径（LD_LIBRARY_PATH）
ENV LD_LIBRARY_PATH=/usr/local/115Browser

# 可选：把可执行程序路径加入 PATH
ENV PATH=/usr/local/115Browser:$PATH
RUN \
  echo "**** install packages ****" && \
  apt-get update && \
  apt-get install -y \
    libatk1.0-0 \
    libatk-bridge2.0-0 \
    libcups2 \
    libnss3 \
    libxcomposite1 \
    libxdamage1 \
    libxkbcommon0 \
    thunar \
    xz-utils && \
  DOWNLOAD_URL="https://down.115.com/client/115pc/lin/115br_v${VERSION_115}.deb" && \
  curl -o \
    /tmp/115br_v${VERSION_115}.deb -L \
    "${DOWNLOAD_URL}" && \
  dpkg-deb -x /tmp/115br_v${VERSION_115}.deb / && \
  cp \
    /usr/local/115Browser/res/115Browser.png \
    /usr/share/selkies/www/icon.png && \
  echo "**** cleanup ****" && \
  apt-get autoclean && \
  rm -rf \
    /root/.cache \
    /var/lib/apt/lists/* \
    /var/tmp/* \
    /tmp/*

# add local files
COPY /root /

# ports and volumes
EXPOSE 3001

VOLUME /config

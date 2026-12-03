# Образ для Pterodactyl: GraalVM Community 25 (JDK 25.0.5.1, ноябрь 2026), по образцу pterodactyl/yolks java.
FROM debian:bookworm-slim

ARG GRAAL_URL=https://github.com/graalvm/graalvm-ce-builds/releases/download/graal-25.6.5.1/graalvm-community-jdk-25i6-25.0.5.1_linux-x64_bin.tar.gz
ARG GRAAL_SHA256=d792848db26f1602f0a5cf2cd9279d9a652d32ab450d891ce616c9ca67e359d0

RUN apt-get update -y \
 && apt-get install -y --no-install-recommends curl ca-certificates openssl git tar sqlite3 fontconfig libfreetype6 tzdata iproute2 libstdc++6 lsof \
 && curl -fsSL -o /tmp/graal.tar.gz "$GRAAL_URL" \
 && echo "$GRAAL_SHA256  /tmp/graal.tar.gz" | sha256sum -c - \
 && mkdir -p /opt/graalvm && tar -xzf /tmp/graal.tar.gz -C /opt/graalvm --strip-components=1 \
 && rm -rf /tmp/graal.tar.gz /var/lib/apt/lists/* \
 && useradd -d /home/container -m container

# Без UTF-8 локали Java читает имена файлов как ASCII и не видит файлы с кириллицей (так пропали NPC).
ENV JAVA_HOME=/opt/graalvm PATH=/opt/graalvm/bin:$PATH LANG=C.UTF-8 LC_ALL=C.UTF-8
USER container
ENV USER=container HOME=/home/container
WORKDIR /home/container

COPY entrypoint.sh /entrypoint.sh
CMD ["/bin/bash", "/entrypoint.sh"]

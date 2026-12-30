#定时任务
FROM golang:1.27.4-alpine AS scheduler
RUN CGO_ENABLED=0 go install github.com/aptible/supercronic@v0.2.52

#MySQL
FROM ghcr.io/yumemi-inc/mysql:5.7

ENV TZ=Asia/Shanghai
RUN sed -i 's/deb.debian.org/archive.debian.org/g' /etc/apt/sources.list \
    && sed -i 's/security.debian.org/archive.debian.org/g' /etc/apt/sources.list \
    && sed -i '/buster-updates/d' /etc/apt/sources.list \
    && apt update -y \
    && DEBIAN_FRONTEND=noninteractive apt install -y python3-pip gzip tar tzdata findutils \
    && python3 -m pip install --no-cache-dir supervisor==4.2.5 \
    && apt clean \
    && rm -rf /var/lib/apt/lists/* \
    && ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime \
    && echo "Asia/Shanghai" > /etc/timezone \
    && mkdir -p /backup /var/log/supervisor

COPY --from=scheduler /go/bin/supercronic /usr/local/bin/supercronic
COPY ./docker/supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY ./docker/supercronic.conf /etc/supercronic.conf
COPY ./docker/backup.sh /usr/local/bin/backup.sh

RUN chmod +x /usr/local/bin/backup.sh

CMD ["supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
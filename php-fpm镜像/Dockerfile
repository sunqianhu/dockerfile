#基础镜像
FROM php:8.0-fpm

#apt加速
RUN sed -i 's/deb.debian.org/mirrors.aliyun.com/g' /etc/apt/sources.list && \
    sed -i 's/security.debian.org/mirrors.aliyun.com/g' /etc/apt/sources.list

#安装基础软件
RUN apt-get update && apt-get install -y \
    libzip-dev \
    zip \
    && rm -rf /var/lib/apt/lists/*

#安装扩展
RUN docker-php-ext-install pdo pdo_mysql
RUN docker-php-ext-enable pdo_mysql
RUN docker-php-ext-install zip
RUN docker-php-ext-enable zip

#设置工作目录
WORKDIR /var/www/html

#暴露端口
EXPOSE 9000

#容器启动后运行的命令
CMD ["php-fpm"]

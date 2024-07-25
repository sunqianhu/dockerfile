FROM php:8.0-fpm

#替换apt源为阿里云镜像
RUN sed -i 's/deb.debian.org/mirrors.aliyun.com/g' /etc/apt/sources.list && \
    sed -i 's/security.debian.org/mirrors.aliyun.com/g' /etc/apt/sources.list

#安装Nginx和必要的系统工具
RUN apt-get update && apt-get install -y \
    libzip-dev \
    zip \
    nginx && \
    apt-get clean && \ 
    rm -rf /var/lib/apt/lists/* && \
    docker-php-ext-install pdo_mysql zip

#工作目录
WORKDIR /app
COPY . /app
COPY docker/default.conf /etc/nginx/conf.d/default.conf

#暴露Nginx和PHP的端口
EXPOSE 80

#容器启动时执行的命令
CMD ["sh", "-c", "nginx && php-fpm"]


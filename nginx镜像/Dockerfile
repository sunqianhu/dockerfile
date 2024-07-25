#基础镜像
FROM nginx

#设置工作目录
WORKDIR /app

#拷贝
COPY . .

#暴露端口
EXPOSE 80

#启动
CMD ["nginx", "-g", "daemon off;"]

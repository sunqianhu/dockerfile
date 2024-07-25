#基础镜像
FROM node:16.5.0 as node
#工作目录
WORKDIR /app
#拷贝
COPY . /app
RUN npm install && npm run build

#基础镜像
FROM nginx:1.21
#工作目录
WORKDIR /app
#拷贝
COPY --from=node /app/dist /app
#暴露
EXPOSE 80
#运行
CMD ["nginx", "-g", "daemon off;"]

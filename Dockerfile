# 使用官方的 Node.js 18 slim 镜像作为基础
FROM node:18-slim

# 在容器内设置工作目录
WORKDIR /usr/src/app

# 复制 package.json 和 package-lock.json (如果存在)
# 这可以利用 Docker 的层缓存机制，只有在依赖更新时才重新安装
COPY package*.json ./

# 安装应用依赖
RUN npm install

# 将应用源代码复制到工作目录
COPY . .

# Hugging Face Spaces 会自动将外部端口映射到此端口
# 我们的 server.js 已经配置为使用 process.env.PORT，默认为 7860
EXPOSE 7860

# 定义启动应用的命令
CMD [ "node", "server.js" ]

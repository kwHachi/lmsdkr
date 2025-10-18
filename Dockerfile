# 使用轻量 JRE 作为运行镜像
FROM eclipse-temurin:21-jre-alpine

# 应用目录
WORKDIR /app

# 将 fat jar 拷贝到容器
COPY app.jar /app/app.jar

# Fly 会注入 PORT 环境变量，Ktor 要监听 0.0.0.0:PORT
ENV PORT=8080

# 可选：显式暴露容器端口（便于本地调试）
EXPOSE 8080

# 运行命令：将 PORT 传给 Ktor（你需要确保应用读取 PORT 或直接监听 0.0.0.0:8080）
CMD ["java", "-jar", "/app/app.jar"]

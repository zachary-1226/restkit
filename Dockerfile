# 使用官方 Golang 1.24 镜像作为构建环境
FROM golang:1.24-alpine AS builder

# 1. 基础镜像与全局工作目录
WORKDIR /app

# 安装必要的系统库支持编译
RUN apk add --no-cache git gcc musl-dev

# 2. 拷贝代码并下载依赖
COPY . .
RUN go mod download

# 3. 编译主程序
# 编译 examples 目录下的主入口，生成可执行文件
RUN cd examples && go build -o /app/api_runner api_runner.go config.go models.go schema.go

# 4. 运行阶段
FROM alpine:latest

WORKDIR /app

# 安装必要的 ca-certificates，确保可以使用 https
RUN apk add --no-cache ca-certificates

# 从 builder 阶段复制二进制文件及配置
COPY --from=builder /app/api_runner .
COPY --from=builder /app/examples/development.yml .

# 5. 暴露 8080 端口
EXPOSE 8080

# 设置默认环境变量
ENV ENV=development

# 6. 容器启动入口
CMD ["./api_runner"]

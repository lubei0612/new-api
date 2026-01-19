#!/bin/bash

# 部署脚本
echo "开始部署 New-API..."

# 拉取最新代码
git pull origin main

# 停止旧容器
docker-compose -f docker-compose.prod.yml down

# 拉取最新镜像
docker-compose -f docker-compose.prod.yml pull

# 启动服务
docker-compose -f docker-compose.prod.yml up -d

# 查看日志
docker-compose -f docker-compose.prod.yml logs -f --tail=50

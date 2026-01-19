# 生产环境部署指南

## 部署前准备

1. 修改 `.env.production` 中的敏感信息：
   - `SQL_DSN` 中的数据库密码
   - `SESSION_SECRET` 改为随机字符串
   
2. 修改 `docker-compose.prod.yml` 中的：
   - `POSTGRES_PASSWORD` 改为强密码（需与 SQL_DSN 中的密码一致）

## 腾讯云服务器部署步骤

### 1. 安装 Docker 和 Docker Compose

```bash
# 安装 Docker
curl -fsSL https://get.docker.com | bash

# 启动 Docker
systemctl start docker
systemctl enable docker

# 安装 Docker Compose
curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose
```

### 2. 克隆项目

```bash
git clone https://github.com/lubei0612/new-api.git
cd new-api
```

### 3. 配置环境变量

```bash
# 编辑生产环境配置
vim .env.production

# 修改以下内容：
# - SQL_DSN 中的密码
# - SESSION_SECRET 随机字符串
```

### 4. 启动服务

```bash
# 使用部署脚本
chmod +x deploy.sh
./deploy.sh

# 或手动启动
docker-compose -f docker-compose.prod.yml up -d
```

### 5. 查看日志

```bash
docker-compose -f docker-compose.prod.yml logs -f
```

### 6. 配置反向代理（可选）

使用 Nginx 配置 HTTPS：

```nginx
server {
    listen 80;
    server_name your-domain.com;
    
    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

## 更新部署

```bash
./deploy.sh
```

## 备份数据

```bash
# 备份 PostgreSQL
docker exec postgres pg_dump -U newapi new-api > backup.sql

# 备份数据目录
tar -czf data-backup.tar.gz ./data
```

## 故障排查

```bash
# 查看容器状态
docker-compose -f docker-compose.prod.yml ps

# 查看日志
docker-compose -f docker-compose.prod.yml logs new-api

# 重启服务
docker-compose -f docker-compose.prod.yml restart
```

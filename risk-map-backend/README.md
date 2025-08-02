# 风险地图后端系统

## 快速开始

### 1. 环境配置

创建 `.env` 文件（参考 `.env.example`）：

```bash
# 数据库配置
DB_HOST=localhost
DB_PORT=5432
DB_NAME=risk_map_db
DB_USER=postgres
DB_PASSWORD=your_password

# 服务器配置
PORT=3001
NODE_ENV=development

# JWT配置
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
JWT_EXPIRES_IN=24h

# CORS配置
CORS_ORIGIN=http://localhost:3000
```

### 2. 数据库初始化

确保PostgreSQL和PostGIS已安装，然后运行：

```bash
psql -U postgres -d risk_map_db -f database/init.sql
```

### 3. 启动服务

```bash
# 开发模式
npm run dev

# 生产构建
npm run build
npm start
```

## API接口

- 健康检查: `GET /api/health`
- API文档: `GET /api`
- 认证相关: `/api/auth/*`
- 事件管理: `/api/events/*`

## 默认账户

- 管理员: `admin` / `admin123`
- 测试用户: `testuser` / `user123`
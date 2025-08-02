# 🗺️ 风险地图系统

基于Vue 3 + TypeScript + Express + PostgreSQL/PostGIS的WebGIS风险事件管理系统。

## 📁 项目结构

```
project/
├── risk-map-frontend/     # Vue 3前端项目
│   ├── src/
│   │   ├── views/         # 页面组件
│   │   ├── router/        # 路由配置
│   │   └── main.ts        # 入口文件
│   ├── vite.config.ts     # Vite配置
│   └── package.json
├── risk-map-backend/      # Node.js后端项目
│   ├── src/
│   │   └── server.ts      # 服务器入口
│   ├── database/
│   │   └── init.sql       # 数据库初始化脚本
│   └── package.json
└── start-dev.ps1          # 开发环境启动脚本
```

## 🚀 快速开始

### 前置要求

- Node.js 18+ 
- PostgreSQL 12+ 
- PostGIS 扩展

### 1. 安装依赖

```bash
# 安装前端依赖
cd risk-map-frontend
npm install

# 安装后端依赖  
cd ../risk-map-backend
npm install
```

### 2. 配置数据库

```bash
# 创建数据库
createdb risk_map_db

# 运行初始化脚本
psql -U postgres -d risk_map_db -f risk-map-backend/database/init.sql
```

### 3. 配置环境变量

在 `risk-map-backend` 目录创建 `.env` 文件：

```bash
DB_HOST=localhost
DB_PORT=5432  
DB_NAME=risk_map_db
DB_USER=postgres
DB_PASSWORD=your_password
PORT=3001
JWT_SECRET=your-secret-key
CORS_ORIGIN=http://localhost:3000
```

### 4. 启动开发服务

#### 使用启动脚本 (Windows)
```powershell
./start-dev.ps1
```

#### 手动启动
```bash
# 启动后端 (端口3001)
cd risk-map-backend
npm run dev

# 启动前端 (端口3000)  
cd risk-map-frontend
npm run dev
```

## 🌐 访问地址

- **前端界面**: http://localhost:3000
- **后端API**: http://localhost:3001  
- **健康检查**: http://localhost:3001/api/health

## 🔐 默认账户

- **管理员**: `admin` / `admin123`
- **测试用户**: `testuser` / `user123`

## 🗺️ 功能特性

### 已实现
- ✅ 项目基础架构搭建
- ✅ Vue 3 + TypeScript + Element Plus前端
- ✅ Express + TypeScript + PostgreSQL后端  
- ✅ PostGIS空间数据支持
- ✅ Cesium 3D地图集成
- ✅ 基础API接口框架

### 开发中
- 🔧 用户认证与授权
- 🔧 风险事件CRUD操作
- 🔧 地图空间查询
- 🔧 实时数据更新

## 🛠️ 技术栈

### 前端
- **框架**: Vue 3 + TypeScript
- **构建工具**: Vite  
- **UI库**: Element Plus
- **地图引擎**: Cesium
- **图表库**: ECharts
- **状态管理**: Pinia
- **路由**: Vue Router

### 后端  
- **运行时**: Node.js + TypeScript
- **框架**: Express
- **数据库**: PostgreSQL + PostGIS
- **认证**: JSON Web Token
- **加密**: bcryptjs

## 📝 开发指南

### API接口文档
- `GET /api/health` - 健康检查
- `POST /api/auth/login` - 用户登录
- `POST /api/auth/register` - 用户注册  
- `GET /api/events` - 获取风险事件列表
- `POST /api/events` - 创建风险事件

### 数据库表结构
- `users` - 用户表
- `danger_events` - 危险事件表（包含空间字段）

## 📄 许可证

ISC License
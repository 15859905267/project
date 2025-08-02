# 🚀 手动启动指南

## 问题原因

您遇到的错误不是 Node.js 配置问题，而是**在错误目录下运行命令**导致的。

## ❌ 错误的做法

```bash
# 在项目根目录 E:\webgis\project 运行 (错误)
PS E:\webgis\project> npm run dev          # ❌ 根目录没有package.json
PS E:\webgis\project> node dist/server.js  # ❌ 根目录没有dist目录
```

## ✅ 正确的启动步骤

### 方法一：使用启动脚本（推荐）

```bash
# 在项目根目录 E:\webgis\project 运行
PS E:\webgis\project> .\start-all.bat      # 一键启动前后端
PS E:\webgis\project> .\test-system.bat    # 测试服务状态
```

### 方法二：手动启动

#### 1. 启动后端服务器

```bash
# 进入后端目录
PS E:\webgis\project> cd risk-map-backend

# 启动后端服务器
PS E:\webgis\project\risk-map-backend> node debug-server.js
```

#### 2. 启动前端服务器（新开一个 PowerShell 窗口）

```bash
# 进入前端目录
PS E:\webgis\project> cd risk-map-frontend

# 启动前端服务器
PS E:\webgis\project\risk-map-frontend> npm run dev
```

## 🔍 验证服务状态

### 检查后端

- 浏览器访问: http://localhost:3001/api/health
- 命令行测试: `Invoke-RestMethod -Uri "http://localhost:3001/api/health"`

### 检查前端

- 浏览器访问: http://localhost:3000
- 应该看到"风险地图系统"界面

## 📁 项目目录结构

```
E:\webgis\project\              # 项目根目录
├── risk-map-frontend\          # 前端项目 (Vue 3)
│   ├── package.json            # 前端依赖配置
│   ├── src\                    # 前端源码
│   └── ...
├── risk-map-backend\           # 后端项目 (Node.js)
│   ├── package.json            # 后端依赖配置
│   ├── src\                    # 后端源码
│   ├── debug-server.js         # 调试服务器
│   └── ...
├── start-all.bat               # 一键启动脚本
└── test-system.bat             # 服务测试脚本
```

## 🎯 总结

Node.js 配置是正常的，问题在于目录路径。请使用上述正确方法启动服务！

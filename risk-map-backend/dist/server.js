import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import { Pool } from 'pg';
// 加载环境变量
dotenv.config();
const app = express();
const port = process.env.PORT || 3001;
// 中间件配置
app.use(cors({
    origin: process.env.CORS_ORIGIN || 'http://localhost:3000',
    credentials: true
}));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
// 数据库连接池
let pool = null;
try {
    if (process.env.DB_HOST && process.env.DB_NAME) {
        pool = new Pool({
            host: process.env.DB_HOST || 'localhost',
            port: parseInt(process.env.DB_PORT || '5432'),
            database: process.env.DB_NAME || 'risk_map_db',
            user: process.env.DB_USER || 'postgres',
            password: process.env.DB_PASSWORD || '',
            max: 20,
            idleTimeoutMillis: 30000,
            connectionTimeoutMillis: 2000,
        });
        // 测试数据库连接
        pool.on('connect', () => {
            console.log('✅ 数据库连接成功');
        });
        pool.on('error', (err) => {
            console.error('❌ 数据库连接错误:', err);
        });
    }
    else {
        console.log('⚠️  未配置数据库连接信息，使用演示模式');
    }
}
catch (error) {
    console.error('❌ 数据库初始化失败:', error);
    console.log('⚠️  继续以演示模式启动服务器');
}
// 健康检查接口
app.get('/api/health', async (req, res) => {
    try {
        let dbStatus = 'not configured';
        if (pool) {
            // 测试数据库连接
            await pool.query('SELECT NOW()');
            dbStatus = 'connected';
        }
        res.json({
            status: 'ok',
            message: '风险地图后端服务运行正常',
            timestamp: new Date().toISOString(),
            database: dbStatus
        });
    }
    catch (error) {
        res.json({
            status: 'ok',
            message: '风险地图后端服务运行正常（演示模式）',
            timestamp: new Date().toISOString(),
            database: 'disconnected'
        });
    }
});
// API路由占位符
app.get('/api', (req, res) => {
    res.json({
        message: '欢迎使用风险地图API',
        version: '1.0.0',
        endpoints: {
            health: '/api/health',
            auth: '/api/auth/*',
            events: '/api/events/*'
        }
    });
});
// 用户认证相关路由（占位符）
app.post('/api/auth/login', (req, res) => {
    res.json({ message: '登录接口 - 待实现' });
});
app.post('/api/auth/register', (req, res) => {
    res.json({ message: '注册接口 - 待实现' });
});
// 风险事件相关路由（占位符）
app.get('/api/events', (req, res) => {
    res.json({ message: '获取风险事件列表 - 待实现' });
});
app.post('/api/events', (req, res) => {
    res.json({ message: '创建风险事件 - 待实现' });
});
// 错误处理中间件
app.use((err, req, res, next) => {
    console.error('🚨 服务器错误:', err);
    res.status(500).json({
        status: 'error',
        message: '服务器内部错误',
        ...(process.env.NODE_ENV === 'development' && { error: err.message })
    });
});
// 404处理
app.use('*', (req, res) => {
    res.status(404).json({
        status: 'error',
        message: `路径 ${req.originalUrl} 未找到`
    });
});
// 启动服务器
app.listen(port, () => {
    console.log(`\n🚀 风险地图后端服务已启动`);
    console.log(`📍 服务地址: http://localhost:${port}`);
    console.log(`🔍 健康检查: http://localhost:${port}/api/health`);
    console.log(`📖 API文档: http://localhost:${port}/api`);
    console.log(`🌍 环境: ${process.env.NODE_ENV || 'development'}\n`);
});
// 优雅关闭
process.on('SIGTERM', () => {
    console.log('💤 收到 SIGTERM 信号，正在关闭服务器...');
    if (pool)
        pool.end();
});
process.on('SIGINT', () => {
    console.log('💤 收到 SIGINT 信号，正在关闭服务器...');
    if (pool)
        pool.end();
    process.exit(0);
});
export { pool };
//# sourceMappingURL=server.js.map
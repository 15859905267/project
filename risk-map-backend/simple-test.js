const express = require('express');

const app = express();
const port = 3001;

app.get('/api/health', (req, res) => {
  res.json({
    status: 'ok',
    message: '🎉 后端服务器运行正常！',
    timestamp: new Date().toISOString(),
    version: 'test-1.0.0'
  });
});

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

// CORS支持
app.use((req, res, next) => {
  res.header('Access-Control-Allow-Origin', 'http://localhost:3000');
  res.header('Access-Control-Allow-Headers', 'Origin, X-Requested-With, Content-Type, Accept');
  next();
});

app.listen(port, () => {
  console.log('\n🚀 风险地图后端服务已启动！');
  console.log(`📍 服务地址: http://localhost:${port}`);
  console.log(`🏥 健康检查: http://localhost:${port}/api/health`);
  console.log(`📖 API文档: http://localhost:${port}/api`);
  console.log('✅ 服务器启动成功，可以开始测试了！\n');
});
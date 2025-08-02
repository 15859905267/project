import express from 'express';

const app = express();
const port = 3001;

app.get('/api/health', (req, res) => {
  res.json({
    status: 'ok',
    message: '测试服务器运行正常',
    timestamp: new Date().toISOString()
  });
});

app.get('/api', (req, res) => {
  res.json({
    message: '欢迎使用风险地图API测试版',
    version: '1.0.0-test'
  });
});

app.listen(port, () => {
  console.log(`✅ 测试服务器已启动: http://localhost:${port}`);
  console.log(`🏥 健康检查: http://localhost:${port}/api/health`);
});
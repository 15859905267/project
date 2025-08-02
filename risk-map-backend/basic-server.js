// 最基础的HTTP服务器测试
const http = require('http');

const server = http.createServer((req, res) => {
  res.writeHead(200, {
    'Content-Type': 'application/json',
    'Access-Control-Allow-Origin': '*'
  });
  
  if (req.url === '/api/health') {
    res.end(JSON.stringify({
      status: 'ok',
      message: '🎉 后端服务器运行正常！',
      timestamp: new Date().toISOString(),
      method: 'basic-http'
    }));
  } else if (req.url === '/api') {
    res.end(JSON.stringify({
      message: '欢迎使用风险地图API',
      version: '1.0.0',
      server: 'basic-http'
    }));
  } else {
    res.end(JSON.stringify({error: 'Not Found'}));
  }
});

const port = 3001;
server.listen(port, () => {
  console.log('\n🚀 基础HTTP服务器已启动！');
  console.log(`📍 服务地址: http://localhost:${port}`);
  console.log(`🏥 健康检查: http://localhost:${port}/api/health`);
  console.log(`📖 API文档: http://localhost:${port}/api`);
  console.log('✅ 服务器启动成功！\n');
});

server.on('error', (err) => {
  console.error('❌ 服务器启动失败:', err);
});
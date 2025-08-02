// 调试服务器 - 同步启动以查看错误
console.log('🔍 开始启动调试服务器...');
console.log('Node.js版本:', process.version);
console.log('当前目录:', process.cwd());

try {
  const http = require('http');
  console.log('✅ HTTP模块加载成功');

  const server = http.createServer((req, res) => {
    console.log(`📝 收到请求: ${req.method} ${req.url}`);
    
    res.writeHead(200, {
      'Content-Type': 'application/json',
      'Access-Control-Allow-Origin': '*'
    });
    
    const response = {
      status: 'ok',
      message: '🎉 调试服务器运行正常！',
      timestamp: new Date().toISOString(),
      url: req.url,
      method: req.method
    };
    
    res.end(JSON.stringify(response, null, 2));
  });

  const port = 3001;
  console.log(`🚀 尝试在端口 ${port} 启动服务器...`);
  
  server.listen(port, '127.0.0.1', () => {
    console.log(`✅ 服务器成功启动在 http://127.0.0.1:${port}`);
    console.log(`🏥 健康检查: http://127.0.0.1:${port}/api/health`);
  });

  server.on('error', (err) => {
    console.error('❌ 服务器错误:', err);
    console.error('错误详情:', err.message);
    console.error('错误代码:', err.code);
    if (err.code === 'EADDRINUSE') {
      console.error(`端口 ${port} 已被占用`);
    } else if (err.code === 'EACCES') {
      console.error(`没有权限绑定端口 ${port}`);
    }
  });

} catch (error) {
  console.error('❌ 启动过程中发生错误:', error);
}
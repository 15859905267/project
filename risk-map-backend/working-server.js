// 确保能工作的服务器
console.log("🔍 开始启动工作服务器...");
console.log("Node.js版本:", process.version);
console.log("当前目录:", process.cwd());

const http = require("http");

const server = http.createServer((req, res) => {
  console.log(
    `📝 收到请求: ${req.method} ${req.url} from ${req.connection.remoteAddress}`
  );

  // 设置CORS头
  res.setHeader("Access-Control-Allow-Origin", "*");
  res.setHeader(
    "Access-Control-Allow-Methods",
    "GET, POST, PUT, DELETE, OPTIONS"
  );
  res.setHeader("Access-Control-Allow-Headers", "Content-Type, Authorization");
  res.setHeader("Content-Type", "application/json; charset=utf-8");

  // 处理预检请求
  if (req.method === "OPTIONS") {
    res.writeHead(200);
    res.end();
    return;
  }

  let responseData;
  if (req.url === "/api/health") {
    responseData = {
      status: "ok",
      message: "🎉 后端服务器运行正常！",
      timestamp: new Date().toISOString(),
      url: req.url,
      method: req.method,
      userAgent: req.headers["user-agent"],
      server: "working-server",
    };
  } else if (req.url === "/api") {
    responseData = {
      message: "欢迎使用风险地图API",
      version: "1.0.0",
      endpoints: {
        health: "/api/health",
        auth: "/api/auth/*",
        events: "/api/events/*",
      },
      server: "working-server",
    };
  } else {
    responseData = {
      error: "Not Found",
      url: req.url,
      message: "请访问 /api 或 /api/health",
    };
  }

  const jsonResponse = JSON.stringify(responseData, null, 2);
  res.writeHead(200);
  res.end(jsonResponse);
});

const port = 3001;
const host = "0.0.0.0"; // 绑定所有接口

console.log(`🚀 尝试在 ${host}:${port} 启动服务器...`);

server.listen(port, host, () => {
  console.log(`✅ 服务器成功启动！`);
  console.log(`📍 本地访问: http://localhost:${port}`);
  console.log(`📍 网络访问: http://127.0.0.1:${port}`);
  console.log(`🏥 健康检查: http://localhost:${port}/api/health`);
  console.log(`📖 API文档: http://localhost:${port}/api`);
  console.log(`⚡ 服务器正在监听所有网络接口...`);
});

server.on("error", (err) => {
  console.error("❌ 服务器错误:", err);
  console.error("错误详情:", err.message);
  console.error("错误代码:", err.code);

  if (err.code === "EADDRINUSE") {
    console.error(`❌ 端口 ${port} 已被占用，请：`);
    console.error("   1. 检查其他程序是否使用了该端口");
    console.error("   2. 使用 netstat -ano | findstr :3001 查看");
    console.error("   3. 或者修改端口号");
  } else if (err.code === "EACCES") {
    console.error(`❌ 没有权限绑定端口 ${port}`);
    console.error("   尝试使用管理员权限运行");
  }
  process.exit(1);
});

server.on("listening", () => {
  const addr = server.address();
  console.log(`🎯 服务器正在监听: ${addr.address}:${addr.port}`);
});

// 优雅关闭
process.on("SIGTERM", () => {
  console.log("💤 收到 SIGTERM 信号，正在关闭服务器...");
  server.close();
});

process.on("SIGINT", () => {
  console.log("💤 收到 SIGINT 信号，正在关闭服务器...");
  server.close();
  process.exit(0);
});

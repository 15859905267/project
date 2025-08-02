@echo off
echo ==============================================
echo   风险地图系统 - 启动脚本
echo ==============================================

echo.
echo 🔍 检查Node.js...
node --version
if %errorlevel% neq 0 (
    echo ❌ Node.js未安装或未配置到PATH
    pause
    exit /b 1
)

echo.
echo 🚀 启动后端服务器...
cd risk-map-backend
start "后端服务器" cmd /k "echo 后端服务器启动中... && node debug-server.js"
cd ..

echo.
echo ⏳ 等待后端启动...
timeout /t 5 /nobreak >nul

echo.
echo 🎨 启动前端服务器...
cd risk-map-frontend
start "前端服务器" cmd /k "echo 前端服务器启动中... && npm run dev"
cd ..

echo.
echo ✅ 启动完成！
echo.
echo 📱 前端地址: http://localhost:3000
echo 🔗 后端地址: http://localhost:3001
echo 🏥 健康检查: http://localhost:3001/api/health
echo.
echo 💡 提示：两个服务器窗口已打开，请保持运行状态
echo.
pause
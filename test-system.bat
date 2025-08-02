@echo off
echo ==============================================
echo   风险地图系统 - 服务测试
echo ==============================================

echo.
echo 🔍 检测后端服务 (http://localhost:3001)...
powershell -Command "try { $response = Invoke-RestMethod -Uri 'http://localhost:3001/api/health' -TimeoutSec 5; Write-Host '✅ 后端服务正常' -ForegroundColor Green; Write-Host '   状态:' $response.status -ForegroundColor Gray; Write-Host '   消息:' $response.message -ForegroundColor Gray } catch { Write-Host '❌ 后端服务未响应' -ForegroundColor Red; Write-Host '   请先运行 start-all.bat 启动服务' -ForegroundColor Yellow }"

echo.
echo 🔍 检测前端服务 (http://localhost:3000)...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:3000' -TimeoutSec 5; if ($response.StatusCode -eq 200) { Write-Host '✅ 前端服务正常' -ForegroundColor Green; Write-Host '   状态码:' $response.StatusCode -ForegroundColor Gray } } catch { Write-Host '❌ 前端服务未响应' -ForegroundColor Red; Write-Host '   请先运行 start-all.bat 启动服务' -ForegroundColor Yellow }"

echo.
echo 📋 端口状态检查...
netstat -ano | findstr ":3000 :3001"

echo.
echo 📝 如果服务未启动，请按以下步骤操作：
echo    1. 运行 start-all.bat
echo    2. 等待两个服务器窗口完全启动
echo    3. 再次运行此测试脚本
echo.
pause
# 风险地图系统开发环境启动脚本

Write-Host "🚀 启动风险地图系统开发环境..." -ForegroundColor Green

# 检查Node.js
if (!(Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "❌ 未找到Node.js，请先安装Node.js" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Node.js版本: $(node --version)" -ForegroundColor Green

# 启动后端服务
Write-Host "`n🔧 启动后端服务..." -ForegroundColor Yellow
Start-Process -WindowStyle Minimized -FilePath "powershell" -ArgumentList "-Command", "cd '$PWD\risk-map-backend'; npm run dev"

# 等待2秒
Start-Sleep -Seconds 2

# 启动前端服务  
Write-Host "🎨 启动前端服务..." -ForegroundColor Yellow
Start-Process -WindowStyle Minimized -FilePath "powershell" -ArgumentList "-Command", "cd '$PWD\risk-map-frontend'; npm run dev"

Write-Host "`n✅ 系统启动完成！" -ForegroundColor Green
Write-Host "📱 前端地址: http://localhost:3000" -ForegroundColor Cyan
Write-Host "🔗 后端地址: http://localhost:3001" -ForegroundColor Cyan
Write-Host "🏥 健康检查: http://localhost:3001/api/health" -ForegroundColor Cyan

Write-Host "`n⚠️  注意事项:" -ForegroundColor Yellow
Write-Host "1. 确保PostgreSQL + PostGIS已安装并运行" -ForegroundColor White
Write-Host "2. 在risk-map-backend目录创建.env文件（参考.env.example）" -ForegroundColor White
Write-Host "3. 运行数据库初始化脚本: psql -U postgres -d risk_map_db -f database/init.sql" -ForegroundColor White

Write-Host "`n按任意键关闭此窗口..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
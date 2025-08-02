# 风险地图系统服务测试脚本

Write-Host "🔍 测试风险地图系统服务状态..." -ForegroundColor Green

# 测试后端服务
Write-Host "`n🔧 测试后端服务 (http://localhost:3001)..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3001/api/health" -Method Get -TimeoutSec 5
    Write-Host "✅ 后端服务运行正常" -ForegroundColor Green
    Write-Host "   状态: $($response.status)" -ForegroundColor Gray
    Write-Host "   消息: $($response.message)" -ForegroundColor Gray
} catch {
    Write-Host "❌ 后端服务未响应" -ForegroundColor Red
    Write-Host "   请检查是否已启动: cd risk-map-backend && npm run dev" -ForegroundColor Gray
}

# 测试前端服务
Write-Host "`n🎨 测试前端服务 (http://localhost:3000)..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3000" -Method Get -TimeoutSec 5
    if ($response.StatusCode -eq 200) {
        Write-Host "✅ 前端服务运行正常" -ForegroundColor Green
        Write-Host "   状态码: $($response.StatusCode)" -ForegroundColor Gray
    }
} catch {
    Write-Host "❌ 前端服务未响应" -ForegroundColor Red  
    Write-Host "   请检查是否已启动: cd risk-map-frontend && npm run dev" -ForegroundColor Gray
}

Write-Host "`n📋 系统概况:" -ForegroundColor Cyan
Write-Host "📱 前端地址: http://localhost:3000" -ForegroundColor White
Write-Host "🔗 后端地址: http://localhost:3001" -ForegroundColor White
Write-Host "🏥 健康检查: http://localhost:3001/api/health" -ForegroundColor White
Write-Host "📖 API文档: http://localhost:3001/api" -ForegroundColor White

Write-Host "`n完成！" -ForegroundColor Green
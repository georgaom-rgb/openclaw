#!/bin/bash
# 感知系统启动脚本
# 运行方式: bash /Users/george/.openclaw/workspace/scripts/perception_system.sh

echo "🚀 启动 Daniel 感知系统..."

# 创建感知数据目录
mkdir -p ~/.openclaw/perception/{browser,screen,files,events}

echo "✅ 感知数据目录已创建"
echo "📁 位置: ~/.openclaw/perception/"
echo ""
echo "感知模块状态:"
echo "  [待部署] 浏览器监控"
echo "  [待部署] 屏幕监控"  
echo "  [待部署] 文件监控"
echo ""
echo "下一步: 部署各个感知模块"

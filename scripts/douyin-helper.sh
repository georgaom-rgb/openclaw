#!/bin/bash
#
# douyin-helper.sh - 抖音内容创作辅助工具
#

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE="/Users/george/.openclaw/workspace"

show_help() {
    cat <<EOF
抖音内容创作辅助工具

用法:
  $0 analyze <topic>     - 分析热门话题，生成文案建议
  $0 title <content>     - 为内容生成多个标题选项
  $0 script <topic>      - 生成短视频脚本框架
  $0 tags <content>      - 推荐相关标签

示例:
  $0 analyze "灵活用工"
  $0 title "分享创业经验"
  $0 script "如何找到第一份工作"
EOF
}

analyze_topic() {
    local topic="$1"
    echo "🔥 话题分析: $topic"
    echo ""
    echo "=== 内容方向建议 ==="
    echo ""
    
    # 这里可以集成 AI 生成内容
    # 目前先提供模板
    
    cat <<EOF
1. 【痛点切入】
   - 标题: "做$topic的人，90%都踩过这个坑"
   - 开头: "你是不是也遇到过..."
   - 结构: 问题 → 原因 → 解决方案

2. 【数据震撼】
   - 标题: "$topic行业数据曝光，看完我沉默了"
   - 开头: "刚刚拿到一份内部数据..."
   - 结构: 数据 → 解读 → 趋势

3. 【经验分享】
   - 标题: "从事$topic 10年，我想告诉你真相"
   - 开头: "很多人问我$topic到底..."
   - 结构: 经历 → 教训 → 建议

4. 【对比反差】
   - 标题: "$topic前 vs $topic后，变化太大了"
   - 开头: "看看这个对比..."
   - 结构: 前后对比 → 方法 → 效果

5. 【热点结合】
   - 标题: "从[当前热点]看$topic的未来"
   - 开头: "最近[热点事件]刷屏了..."
   - 结构: 热点 → 关联 → 观点
EOF
}

generate_titles() {
    local content="$1"
    echo "📝 为 \"$content\" 生成标题:"
    echo ""
    
    cat <<EOF
1. 悬念型: "$content？答案出乎意料"
2. 数字型: "3个方法，让你$content效率翻倍"
3. 提问型: "为什么$content这么难？"
4. 对比型: "$content前 vs 后，差距惊人"
5. 情绪型: "关于$content，我必须说点实话"
6. 干货型: "$content完整攻略，建议收藏"
7. 故事型: "从0到1，我是如何$content的"
8. 权威型: "从业10年，$content的真相"
EOF
}

generate_script() {
    local topic="$1"
    echo "🎬 短视频脚本: $topic"
    echo ""
    
    cat <<EOF
【时长建议】30-60秒

【脚本结构】

[0-3秒] 黄金3秒 - 抓眼球
  "关于$topic，很多人不知道的是..."
  或
  "做$topic，这个错误90%的人都犯过"

[3-15秒] 痛点/问题
  - 描述目标观众的困扰
  - 引发共鸣
  例: "你是不是也遇到过...总是...但是..."

[15-40秒] 解决方案/干货
  - 给出具体方法或观点
  - 可以用数字列举 (3个点)
  例: "其实只需要3步: 第一...第二...第三..."

[40-55秒] 效果/案例
  - 展示结果或真实案例
  - 增强可信度

[55-60秒] 行动号召
  - "如果你也想..."
  - "点赞收藏，下期分享..."
  - "评论区告诉我..."

【拍摄建议】
- 前3秒必须有人脸出镜，表情要有张力
- 中间可以配合手势或展示资料
- 结尾回到正面镜头，语气坚定

【字幕样式】
- 关键词用黄色高亮
- 数字放大显示
- 重要句子加动画效果
EOF
}

recommend_tags() {
    local content="$1"
    echo "🏷️ 推荐标签:"
    echo ""
    
    # 基于内容提取关键词
    cat <<EOF
通用热门标签:
#干货分享 #知识分享 #经验分享 #职场 #创业

内容相关标签:
EOF

    # 简单关键词提取（可以改进）
    if [[ "$content" =~ [工作|职场|职业] ]]; then
        echo "#职场干货 #打工人 #职场经验 #升职加薪"
    fi
    if [[ "$content" =~ [创业|生意|赚钱] ]]; then
        echo "#创业 #商业思维 #赚钱 #副业 #轻创业"
    fi
    if [[ "$content" =~ [投资|理财|股票|基金] ]]; then
        echo "#投资理财 #财经 #股票 #基金 #财富管理"
    fi
    if [[ "$content" =~ [生活|日常|家庭] ]]; then
        echo "#生活记录 #vlog日常 #家庭生活 #亲子"
    fi
    
    echo ""
    echo "建议标签数量: 3-5个"
    echo "标签策略: 1-2个大流量标签 + 2-3个精准标签"
}

# 主逻辑
case "$1" in
    analyze)
        analyze_topic "$2"
        ;;
    title)
        generate_titles "$2"
        ;;
    script)
        generate_script "$2"
        ;;
    tags)
        recommend_tags "$2"
        ;;
    *)
        show_help
        ;;
esac

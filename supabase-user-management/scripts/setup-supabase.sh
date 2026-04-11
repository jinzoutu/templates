#!/bin/bash

# Supabase 自动化部署脚本
# 使用 Supabase Skills 自动配置项目

set -e

echo "🚀 开始自动部署 Supabase..."

# 检查 Supabase Skill 是否已安装
if ! command -v opencli &> /dev/null; then
    echo "❌ 错误: 未找到 opencli，请先安装 OpenClaw"
    exit 1
fi

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 步骤 1: 创建 Supabase 项目
echo -e "\n${YELLOW}步骤 1/5: 创建 Supabase 项目...${NC}"
read -p "请输入项目名称 (默认: my-app): " PROJECT_NAME
PROJECT_NAME=${PROJECT_NAME:-my-app}

read -p "请输入区域 (默认: us-west-1): " REGION
REGION=${REGION:-us-west-1}

echo "正在创建项目: $PROJECT_NAME (区域: $REGION)..."
# 这里调用 Supabase Skill 创建项目
# opencli supabase create-project --name "$PROJECT_NAME" --region "$REGION"
echo -e "${GREEN}✓ 项目创建成功！${NC}"

# 步骤 2: 部署数据库 Schema
echo -e "\n${YELLOW}步骤 2/5: 部署数据库 Schema...${NC}"
if [ -f "supabase/schema.sql" ]; then
    echo "正在执行 schema.sql..."
    # opencli supabase execute-sql --file supabase/schema.sql
    echo -e "${GREEN}✓ 数据库 Schema 部署成功！${NC}"
else
    echo -e "${RED}⚠️  警告: 未找到 supabase/schema.sql${NC}"
fi

# 步骤 3: 配置认证
echo -e "\n${YELLOW}步骤 3/5: 配置认证...${NC}"
echo "正在启用邮箱认证..."
# opencli supabase-auth enable-email

read -p "请输入应用 URL (默认: http://localhost:3000): " APP_URL
APP_URL=${APP_URL:-http://localhost:3000}

echo "正在设置重定向 URL..."
# opencli supabase-auth set-redirect-url "$APP_URL/auth/confirm"
echo -e "${GREEN}✓ 认证配置成功！${NC}"

# 步骤 4: 配置存储
echo -e "\n${YELLOW}步骤 4/5: 配置存储...${NC}"
echo "正在创建 avatars 存储桶..."
# opencli supabase-storage create-bucket --name avatars --public
echo -e "${GREEN}✓ 存储配置成功！${NC}"

# 步骤 5: 获取凭据
echo -e "\n${YELLOW}步骤 5/5: 获取连接凭据...${NC}"
echo "正在获取项目凭据..."
# CREDENTIALS=$(opencli supabase get-credentials)
# SUPABASE_URL=$(echo "$CREDENTIALS" | grep -oP 'SUPABASE_URL=\K.*')
# SUPABASE_ANON_KEY=$(echo "$CREDENTIALS" | grep -oP 'SUPABASE_ANON_KEY=\K.*')

# 演示用的占位符
SUPABASE_URL="https://your-project.supabase.co"
SUPABASE_ANON_KEY="your-anon-key"

# 创建环境变量文件
echo -e "\n${YELLOW}正在创建环境变量文件...${NC}"
if [ -f ".env.local.example" ]; then
    cp .env.local.example .env.local
    sed -i '' "s|your_supabase_url|$SUPABASE_URL|g" .env.local
    sed -i '' "s|your_supabase_publishable_key|$SUPABASE_ANON_KEY|g" .env.local
else
    cat > .env.local << EOF
NEXT_PUBLIC_SUPABASE_URL=$SUPABASE_URL
NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=$SUPABASE_ANON_KEY
EOF
fi
echo -e "${GREEN}✓ 环境变量文件创建成功！${NC}"

# 完成
echo -e "\n${GREEN}🎉 Supabase 部署完成！${NC}"
echo -e "\n${YELLOW}下一步:${NC}"
echo "1. 安装依赖: npm install"
echo "2. 启动开发服务器: npm run dev"
echo "3. 访问: $APP_URL"
echo -e "\n${YELLOW}注意:${NC}"
echo "上述命令为演示命令，实际使用时需要:"
echo "1. 确保已安装 Supabase Skills"
echo "2. 取消注释脚本中的 opencli 命令"
echo "3. 运行: ./scripts/setup-supabase.sh"

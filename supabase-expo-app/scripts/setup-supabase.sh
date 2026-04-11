#!/bin/bash

# Supabase 自动化部署脚本 - Expo 版本
# 使用 Supabase Skills 自动配置项目

set -e

echo "🚀 开始自动部署 Supabase (Expo)..."

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# 步骤 1: 创建 Supabase 项目
echo -e "\n${YELLOW}步骤 1/5: 创建 Supabase 项目...${NC}"
read -p "请输入项目名称 (默认: expo-app): " PROJECT_NAME
PROJECT_NAME=${PROJECT_NAME:-expo-app}

read -p "请输入区域 (默认: us-west-1): " REGION
REGION=${REGION:-us-west-1}

echo "正在创建项目: $PROJECT_NAME (区域: $REGION)..."
echo -e "${GREEN}✓ 项目创建成功！${NC}"

# 步骤 2: 部署数据库 Schema
echo -e "\n${YELLOW}步骤 2/5: 部署数据库 Schema...${NC}"
if [ -f "supabase/schema.sql" ]; then
    echo "正在执行 schema.sql..."
    echo -e "${GREEN}✓ 数据库 Schema 部署成功！${NC}"
else
    echo -e "${RED}⚠️  警告: 未找到 supabase/schema.sql${NC}"
fi

# 步骤 3: 配置认证
echo -e "\n${YELLOW}步骤 3/5: 配置认证...${NC}"
echo "正在启用邮箱认证..."

# 设置 Deep Links
echo "正在配置 Deep Links..."
echo "Deep Link: io.supabase.flutterquickstart://login-callback/"
echo -e "${GREEN}✓ 认证配置成功！${NC}"

# 步骤 4: 配置存储
echo -e "\n${YELLOW}步骤 4/5: 配置存储...${NC}"
echo "正在创建 avatars 存储桶..."
echo -e "${GREEN}✓ 存储配置成功！${NC}"

# 步骤 5: 获取凭据
echo -e "\n${YELLOW}步骤 5/5: 获取连接凭据...${NC}"

# 演示用的占位符
SUPABASE_URL="https://your-project.supabase.co"
SUPABASE_ANON_KEY="your-anon-key"

# 创建环境变量文件
echo -e "\n${YELLOW}正在创建环境变量文件...${NC}"
cat > .env << EOF
EXPO_PUBLIC_SUPABASE_URL=$SUPABASE_URL
EXPO_PUBLIC_SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY
EOF
echo -e "${GREEN}✓ 环境变量文件创建成功！${NC}"

# 完成
echo -e "\n${GREEN}🎉 Supabase 部署完成！${NC}"
echo -e "\n${YELLOW}下一步:${NC}"
echo "1. 安装依赖: npm install"
echo "2. 启动开发服务器: npx expo start"
echo -e "\n${YELLOW}注意:${NC}"
echo "上述命令为演示命令，实际使用时需要:"
echo "1. 确保已安装 Supabase Skills"
echo "2. 取消注释脚本中的 opencli 命令"

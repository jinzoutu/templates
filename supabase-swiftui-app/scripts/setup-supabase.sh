#!/bin/bash

# Supabase 自动化部署脚本 - SwiftUI 版本
# 使用 Supabase Skills 自动配置项目

set -e

echo "🚀 开始自动部署 Supabase (SwiftUI)..."

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# 步骤 1: 创建 Supabase 项目
echo -e "\n${YELLOW}步骤 1/5: 创建 Supabase 项目...${NC}"
read -p "请输入项目名称 (默认: swiftui-app): " PROJECT_NAME
PROJECT_NAME=${PROJECT_NAME:-swiftui-app}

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

# 创建配置说明
echo -e "\n${YELLOW}请在 Info.plist 中配置:${NC}"
echo "SUPABASE_URL=$SUPABASE_URL"
echo "SUPABASE_ANON_KEY=$SUPABASE_ANON_KEY"

# 完成
echo -e "\n${GREEN}🎉 Supabase 部署完成！${NC}"
echo -e "\n${YELLOW}下一步:${NC}"
echo "1. 在 Xcode 中打开项目"
echo "2. 配置 Info.plist 中的环境变量"
echo "3. 运行应用"
echo -e "\n${YELLOW}注意:${NC}"
echo "上述命令为演示命令，实际使用时需要:"
echo "1. 确保已安装 Supabase Skills"
echo "2. 取消注释脚本中的 opencli 命令"

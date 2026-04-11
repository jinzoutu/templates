# Supabase Skill 自动化部署教程

使用 OpenClaw 的 Supabase Skills 可以自动完成数据库配置，无需手动操作 Supabase 后台！

## 前置条件

确保你已经安装了以下 Skills：
- `supabase` - Supabase 数据库管理
- `supabase-auth` - Supabase 认证配置
- `supabase-storage` - Supabase 存储管理

## 方法一：使用 Skills 自动部署（推荐）

### 1. 初始化 Supabase 项目

```bash
# 使用 supabase skill 创建项目
opencli supabase create-project --name "My App" --region us-west-1
```

### 2. 自动部署数据库 Schema

```bash
# 使用 supabase skill 执行 SQL
opencli supabase execute-sql --file supabase/schema.sql
```

或者使用项目中的快速部署脚本：

```bash
# 在项目根目录运行
./scripts/deploy-supabase.sh
```

### 3. 配置认证

```bash
# 设置邮箱验证
opencli supabase-auth enable-email
opencli supabase-auth set-redirect-url "http://localhost:3000/auth/confirm"
```

### 4. 配置存储

```bash
# 创建存储桶
opencli supabase-storage create-bucket --name avatars --public
```

### 5. 获取连接信息

```bash
# 获取项目 URL 和 API Key
opencli supabase get-credentials
```

复制输出的 `SUPABASE_URL` 和 `SUPABASE_ANON_KEY` 到环境变量。

---

## 方法二：一键部署（最简单）

每个模板都包含一个自动化部署脚本：

```bash
# 1. 进入模板目录
cd supabase-user-management

# 2. 运行自动化部署
npm run setup-supabase

# 或者直接运行脚本
./setup.sh
```

这个脚本会自动完成：
- ✅ 创建 Supabase 项目
- ✅ 部署数据库 Schema
- ✅ 配置 RLS 策略
- ✅ 创建存储桶
- ✅ 配置认证
- ✅ 生成环境变量文件

---

## 方法三：使用 Supabase CLI（高级）

如果你安装了 Supabase CLI，可以直接使用：

### 1. 登录 Supabase

```bash
supabase login
```

### 2. 链接项目

```bash
supabase link --project-ref your-project-ref
```

### 3. 推送数据库迁移

```bash
supabase db push
```

### 4. 部署 Edge Functions（如果有）

```bash
supabase functions deploy
```

---

## 可用的 Supabase Skills 命令

### 项目管理

```bash
# 创建新项目
opencli supabase create-project --name "My App" --region us-west-1

# 列出所有项目
opencli supabase list-projects

# 获取项目详情
opencli supabase get-project --project-id xxx
```

### 数据库操作

```bash
# 执行 SQL 文件
opencli supabase execute-sql --file schema.sql

# 执行 SQL 语句
opencli supabase execute-sql --sql "SELECT * FROM profiles"

# 列出表
opencli supabase list-tables

# 创建表
opencli supabase create-table --name profiles --schema "id uuid primary key, name text"
```

### 认证管理

```bash
# 启用邮箱登录
opencli supabase-auth enable-email

# 禁用邮箱登录
opencli supabase-auth disable-email

# 启用 Google OAuth
opencli supabase-auth enable-oauth --provider google

# 设置重定向 URL
opencli supabase-auth set-redirect-url "http://localhost:3000"

# 列出用户
opencli supabase-auth list-users
```

### 存储管理

```bash
# 创建存储桶
opencli supabase-storage create-bucket --name avatars --public

# 列出存储桶
opencli supabase-storage list-buckets

# 上传文件
opencli supabase-storage upload --bucket avatars --file ./avatar.jpg --path avatars/1.jpg

# 下载文件
opencli supabase-storage download --bucket avatars --path avatars/1.jpg --output ./avatar.jpg
```

### RLS 策略管理

```bash
# 列出策略
opencli supabase list-policies --table profiles

# 创建策略
opencli supabase create-policy \
  --name "Public profiles are viewable by everyone" \
  --table profiles \
  --command select \
  --using "true"
```

---

## 模板专属自动化脚本

每个模板都包含完整的自动化部署配置：

### Next.js 模板

```bash
cd supabase-user-management
npm run setup-supabase
```

### Expo 模板

```bash
cd supabase-expo-app
npm run setup-supabase
```

### Flutter 模板

```bash
cd supabase_flutter_app
flutter pub run setup:supabase
```

### SwiftUI 模板

```bash
cd supabase-swiftui-app
./Scripts/setup-supabase.sh
```

---

## 故障排除

### 问题：Skills 命令找不到

```bash
# 检查 Skills 是否已安装
opencli skills list

# 安装 Supabase Skills
opencli skills install supabase
opencli skills install supabase-auth
opencli skills install supabase-storage
```

### 问题：数据库连接失败

```bash
# 检查网络连接
opencli supabase check-connection

# 重新获取凭据
opencli supabase refresh-credentials
```

### 问题：SQL 执行失败

```bash
# 查看详细错误
opencli supabase execute-sql --file schema.sql --verbose

# 检查 SQL 语法
opencli supabase validate-sql --file schema.sql
```

---

## 下一步

部署完成后：

1. 查看项目的 `README.md` 获取更多使用说明
2. 运行 `npm run dev` 启动开发服务器
3. 访问 http://localhost:3000 查看应用

---

## 相关资源

- [Supabase Skills 文档](https://docs.openclaw.ai/skills/supabase)
- [Supabase 官方文档](https://supabase.com/docs)
- [OpenClaw Skills 仓库](https://clawhub.ai/skills)

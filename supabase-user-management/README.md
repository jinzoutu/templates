# Supabase User Management - Next.js Template

一个使用 Next.js 和 Supabase 构建的用户管理应用模板。

## 功能特性

- ✅ 用户注册/登录
- ✅ 邮箱验证
- ✅ 个人资料管理
- ✅ 头像上传
- ✅ Row Level Security (RLS)
- ✅ Server-Side Auth
- ✅ TypeScript
- ✅ Tailwind CSS

## 技术栈

- **框架**: Next.js 15+ (App Router)
- **数据库**: Supabase (PostgreSQL)
- **认证**: Supabase Auth
- **存储**: Supabase Storage
- **样式**: Tailwind CSS
- **语言**: TypeScript

## 快速开始

### 方法一：使用 Supabase Skills 自动化部署（推荐）

使用 OpenClaw 的 Supabase Skills 可以一键完成所有配置！

```bash
# 1. 运行自动化部署脚本
npm run setup-supabase

# 或者直接运行脚本
./scripts/setup-supabase.sh
```

这个脚本会自动完成：
- ✅ 创建 Supabase 项目
- ✅ 部署数据库 Schema
- ✅ 配置 RLS 策略
- ✅ 创建存储桶
- ✅ 配置认证
- ✅ 生成环境变量文件

详见 [SUPABASE_SKILLS_GUIDE.md](../SUPABASE_SKILLS_GUIDE.md) 获取完整教程。

---

### 方法二：手动配置

#### 1. 创建 Supabase 项目

1. 访问 [Supabase Dashboard](https://supabase.com/dashboard)
2. 创建新项目
3. 等待数据库启动

#### 2. 设置数据库 Schema

在 Supabase Dashboard 的 SQL Editor 中运行：

```sql
-- 复制 supabase/schema.sql 的内容
```

或者点击 **User Management Starter** 快速开始。

#### 3. 配置环境变量

```bash
cp .env.local.example .env.local
```

编辑 `.env.local`：

```env
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=your_supabase_publishable_key
```

从 [API Keys 设置页面](https://supabase.com/dashboard/project/_/settings/api-keys) 获取密钥。

### 4. 安装依赖

```bash
npm install
```

### 5. 启动开发服务器

```bash
npm run dev
```

访问 [http://localhost:3000](http://localhost:3000)

## 项目结构

```
supabase-user-management/
├── app/
│   ├── account/
│   │   ├── account-form.tsx    # 账户表单组件
│   │   ├── avatar.tsx          # 头像上传组件
│   │   └── page.tsx            # 账户页面
│   ├── auth/
│   │   └── confirm/
│   │       └── route.ts        # 邮箱确认端点
│   ├── login/
│   │   ├── actions.ts          # 登录/注册 Actions
│   │   └── page.tsx            # 登录页面
│   ├── error.tsx               # 错误页面
│   ├── globals.css             # 全局样式
│   ├── layout.tsx              # 根布局
│   ├── loading.tsx             # 加载状态
│   └── page.tsx                # 首页（重定向）
├── lib/
│   └── supabase/
│       ├── client.ts           # 客户端 Supabase
│       ├── server.ts           # 服务端 Supabase
│       └── middleware.ts       # Session 更新逻辑
├── supabase/
│   └── schema.sql              # 数据库 Schema
├── .env.local.example          # 环境变量示例
└── package.json
```

## 数据库表结构

### profiles 表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | uuid | 主键，关联 auth.users |
| username | text | 用户名 |
| full_name | text | 姓名 |
| avatar_url | text | 头像 URL |
| website | text | 网站 |
| updated_at | timestamp | 更新时间 |

## Row Level Security (RLS)

- **SELECT**: 所有人可见
- **INSERT**: 只能插入自己的资料
- **UPDATE**: 只能更新自己的资料

## 邮件模板设置

在 [Auth Templates](https://supabase.com/dashboard/project/_/auth/templates) 页面修改确认邮件：

将 `{{ .ConfirmationURL }}` 改为：
```
{{ .SiteURL }}/auth/confirm?token_hash={{ .TokenHash }}&type=email
```

## 部署

### Vercel (推荐)

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/supabase/supabase/tree/master/examples/user-management/nextjs-user-management)

### 其他平台

```bash
npm run build
npm start
```

## 相关资源

- [Supabase 文档](https://supabase.com/docs)
- [Next.js 文档](https://nextjs.org/docs)
- [完整示例](https://github.com/supabase/supabase/tree/master/examples/user-management/nextjs-user-management)

## License

MIT

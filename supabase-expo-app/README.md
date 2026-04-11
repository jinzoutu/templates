# Supabase Expo User Management Template

一个使用 Expo 和 Supabase 构建的用户管理 React Native 应用模板。

## 功能特性

- ✅ 用户注册/登录
- ✅ 会话持久化（加密存储）
- ✅ 个人资料管理
- ✅ 头像上传
- ✅ Row Level Security (RLS)
- ✅ TypeScript
- ✅ Expo SDK 54

## 技术栈

- **框架**: Expo (React Native)
- **数据库**: Supabase (PostgreSQL)
- **认证**: Supabase Auth
- **存储**: Supabase Storage
- **本地存储**: expo-secure-store + AsyncStorage (AES-256 加密)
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

访问 [database.new](https://database.new) 或 [Supabase Dashboard](https://supabase.com/dashboard) 创建新项目。

#### 2. 设置数据库

在 SQL Editor 中运行以下脚本：

```sql
-- 复制 supabase/schema.sql 的内容
```

这会创建：
- `profiles` 表
- RLS 策略
- 用户触发器
- `avatars` 存储桶

#### 3. 配置环境变量

```bash
cp .env.example .env
```

编辑 `.env`：

```env
EXPO_PUBLIC_SUPABASE_URL=your_supabase_url
EXPO_PUBLIC_SUPABASE_PUBLISHABLE_KEY=your_supabase_publishable_key
```

从 [API Keys 设置页面](https://supabase.com/dashboard/project/_/settings/api-keys) 获取密钥。

### 4. 安装依赖

```bash
npm install
```

### 5. 启动应用

```bash
# 启动开发服务器
npx expo start

# iOS 模拟器
npm run ios

# Android 模拟器
npm run android
```

## 项目结构

```
supabase-expo-app/
├── components/
│   ├── Auth.tsx            # 登录/注册组件
│   ├── Account.tsx         # 账户管理组件
│   └── Avatar.tsx          # 头像上传组件
├── lib/
│   └── supabase.ts         # Supabase 客户端（加密存储）
├── supabase/
│   └── schema.sql          # 数据库 Schema
├── .env.example            # 环境变量示例
├── App.tsx                 # 主应用组件
├── app.json                # Expo 配置
└── package.json
```

## 数据库表结构

### profiles 表

| 字段 | 类型 | 说明 |
|------|------|------|
| id | uuid | 主键，关联 auth.users |
| username | text | 用户名（唯一） |
| full_name | text | 姓名 |
| avatar_url | text | 头像 URL |
| website | text | 网站 |
| updated_at | timestamp | 更新时间 |

## Row Level Security (RLS)

- **SELECT**: 所有人可见
- **INSERT**: 只能插入自己的资料
- **UPDATE**: 只能更新自己的资料

## 会话安全

使用 AES-256 加密存储会话：

1. 生成 256-bit 加密密钥
2. 密钥存储在 Expo SecureStore
3. 会话数据加密后存储在 AsyncStorage

## 环境变量说明

Expo 要求环境变量必须以 `EXPO_PUBLIC_` 开头：

- `EXPO_PUBLIC_SUPABASE_URL` - Supabase 项目 URL
- `EXPO_PUBLIC_SUPABASE_PUBLISHABLE_KEY` - Supabase 发布密钥

## 邮箱验证

默认情况下，Supabase Auth 需要邮箱验证才能创建会话。

测试时可禁用邮箱验证：
1. 进入 [Auth Providers 设置](https://supabase.com/dashboard/project/_/auth/providers)
2. 关闭 "Confirm email"

## 下一步

- 实现 [Deep Linking](https://supabase.com/docs/guides/auth/native-mobile-deep-linking?platform=react-native) 支持邮箱验证
- 添加社交登录（Google, Apple 等）
- 启用双因素认证

## 相关资源

- [Supabase 文档](https://supabase.com/docs)
- [Expo 文档](https://docs.expo.dev)
- [React Native 文档](https://reactnative.dev)
- [完整示例](https://github.com/supabase/supabase/tree/master/examples/user-management/expo-user-management)

## License

MIT

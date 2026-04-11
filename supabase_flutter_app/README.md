# Supabase Flutter User Management Template

一个使用 Flutter 和 Supabase 构建的用户管理应用模板。

## 功能特性

- ✅ 用户注册/登录
- ✅ 会话管理
- ✅ 个人资料管理
- ✅ 头像上传
- ✅ Row Level Security (RLS)
- ✅ Deep Links 支持
- ✅ Material 3 设计

## 技术栈

- **框架**: Flutter 3.10+
- **数据库**: Supabase (PostgreSQL)
- **认证**: Supabase Auth
- **存储**: Supabase Storage
- **语言**: Dart

## 快速开始

### 方法一：使用 Supabase Skills 自动化部署（推荐）

使用 OpenClaw 的 Supabase Skills 可以一键完成所有配置！

```bash
# 1. 运行自动化部署脚本
./scripts/setup-supabase.sh
```

这个脚本会自动完成：
- ✅ 创建 Supabase 项目
- ✅ 部署数据库 Schema
- ✅ 配置 RLS 策略
- ✅ 创建存储桶
- ✅ 配置认证和 Deep Links
- ✅ 生成环境变量配置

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

#### 3. 配置 Deep Links

在 Supabase Dashboard 的 [Auth URL Configuration](https://supabase.com/dashboard/project/_/auth/url-configuration) 添加：

```
io.supabase.flutterquickstart://login-callback/
```

### 4. 运行应用

```bash
# 设置环境变量
flutter run --dart-define=SUPABASE_URL=your_supabase_url \
             --dart-define=SUPABASE_PUBLISHABLE_KEY=your_supabase_key

# 或者创建 .env 文件并使用 flutter_dotenv
flutter run
```

## 项目结构

```
supabase_flutter_app/
├── lib/
│   ├── components/
│   │   └── avatar.dart         # 头像上传组件
│   ├── pages/
│   │   ├── login_page.dart     # 登录/注册页面
│   │   └── account_page.dart   # 账户管理页面
│   └── main.dart               # 应用入口
├── supabase/
│   └── schema.sql              # 数据库 Schema
├── ios/Runner/Info.plist       # iOS Deep Links 配置
├── android/app/src/main/AndroidManifest.xml  # Android Deep Links 配置
├── pubspec.yaml
└── README.md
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

## Deep Links 配置

### iOS (Info.plist)

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Editor</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>io.supabase.flutterquickstart</string>
        </array>
    </dict>
</array>
```

### Android (AndroidManifest.xml)

```xml
<intent-filter>
    <action android:name="android.intent.action.VIEW" />
    <category android:name="android.intent.category.DEFAULT" />
    <category android:name="android.intent.category.BROWSABLE" />
    <data
        android:scheme="io.supabase.flutterquickstart"
        android:host="login-callback" />
</intent-filter>
```

## 环境变量

使用 `--dart-define` 传递环境变量：

```bash
flutter run \
  --dart-define=SUPABASE_URL=your_supabase_url \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=your_supabase_key
```

## 运行平台

```bash
# iOS
flutter run -d ios

# Android
flutter run -d android

# Web
flutter run -d web-server --web-hostname localhost --web-port 3000

# macOS
flutter run -d macos

# Windows
flutter run -d windows

# Linux
flutter run -d linux
```

## 相关资源

- [Supabase 文档](https://supabase.com/docs)
- [Flutter 文档](https://docs.flutter.dev)
- [supabase_flutter 包](https://pub.dev/packages/supabase_flutter)
- [完整示例](https://github.com/supabase/supabase/tree/master/examples/user-management/flutter-user-management)

## License

MIT

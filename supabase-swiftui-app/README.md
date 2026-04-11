# Supabase SwiftUI User Management Template

一个使用 SwiftUI 和 Supabase 构建的 iOS 用户管理应用模板。

## 功能特性

- ✅ 用户注册/登录
- ✅ 会话管理
- ✅ 个人资料管理
- ✅ 头像上传
- ✅ Row Level Security (RLS)
- ✅ SwiftUI 原生设计
- ✅ iOS 15.0+ 支持

## 技术栈

- **框架**: SwiftUI
- **数据库**: Supabase (PostgreSQL)
- **认证**: Supabase Auth
- **存储**: Supabase Storage
- **语言**: Swift 5.5+
- **最低版本**: iOS 15.0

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
- ✅ 配置认证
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

#### 3. 配置 Xcode 项目

1. 打开 `SupabaseSwiftUIApp.xcodeproj`
2. 在项目设置中，选择 `SupabaseSwiftUIApp` target
3. 在 `Info` 标签页中，添加以下到 `Custom iOS Target Properties`：

```xml
<key>SUPABASE_URL</key>
<string>your_supabase_url</string>
<key>SUPABASE_ANON_KEY</key>
<string>your_supabase_anon_key</string>
```

或者，创建 `Config.xcconfig` 文件：

```
SUPABASE_URL = your_supabase_url
SUPABASE_ANON_KEY = your_supabase_anon_key
```

### 4. 添加 Supabase 依赖

使用 Swift Package Manager 添加 `supabase-swift`：

1. 在 Xcode 中，选择 `File > Add Package Dependencies...`
2. 输入：`https://github.com/supabase-community/supabase-swift`
3. 选择最新版本
4. 添加以下包产品：
   - `Supabase`
   - `SupabaseAuth`
   - `SupabaseStorage`
   - `PostgREST`

### 5. 配置 Info.plist

添加以下权限：

```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>需要访问相册以选择头像</string>
<key>NSCameraUsageDescription</key>
<string>需要访问相机以拍摄头像</string>
```

### 6. 运行应用

选择模拟器或真机，点击运行按钮。

## 项目结构

```
supabase-swiftui-app/
├── SupabaseSwiftUIApp/
│   ├── SupabaseSwiftUIApp.swift     # 应用入口
│   ├── Supabase.swift                # Supabase 客户端
│   ├── ContentView.swift             # 主视图
│   ├── AuthView.swift                # 登录/注册视图
│   ├── AccountView.swift             # 账户管理视图
│   └── AvatarView.swift              # 头像组件
├── supabase/
│   └── schema.sql                    # 数据库 Schema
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

## 核心代码说明

### Supabase 初始化

```swift
// Supabase.swift
class Supabase {
    static let client = SupabaseClient(
        supabaseURL: URL(string: "your_url")!,
        supabaseKey: "your_anon_key"
    )
}
```

### 登录

```swift
let response = try await Supabase.client.auth.signIn(
    email: email,
    password: password
)
```

### 注册

```swift
_ = try await Supabase.client.auth.signUp(
    email: email,
    password: password
)
```

### 查询数据

```swift
let profile: Profile = try await Supabase.client
    .from("profiles")
    .select()
    .eq("id", value: userId)
    .single()
    .execute()
    .value
```

### 上传文件

```swift
try await Supabase.client.storage
    .from("avatars")
    .upload(
        path: fileName,
        file: data,
        options: FileOptions(contentType: "image/jpg")
    )
```

## 相关资源

- [Supabase 文档](https://supabase.com/docs)
- [SwiftUI 文档](https://developer.apple.com/documentation/swiftui)
- [supabase-swift](https://github.com/supabase-community/supabase-swift)
- [完整示例](https://github.com/supabase/supabase/tree/master/examples/user-management/swift-user-management)

## License

MIT

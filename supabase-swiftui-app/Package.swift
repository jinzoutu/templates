import PackageDescription

let package = Package(
    name: "SupabaseSwiftUIApp",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .executable(
            name: "SupabaseSwiftUIApp",
            targets: ["SupabaseSwiftUIApp"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/supabase-community/supabase-swift",
            from: "2.0.0"
        )
    ],
    targets: [
        .executableTarget(
            name: "SupabaseSwiftUIApp",
            dependencies: [
                .product(name: "Supabase", package: "supabase-swift"),
                .product(name: "SupabaseAuth", package: "supabase-swift"),
                .product(name: "SupabaseStorage", package: "supabase-swift"),
                .product(name: "PostgREST", package: "supabase-swift")
            ],
            path: "SupabaseSwiftUIApp"
        )
    ]
)

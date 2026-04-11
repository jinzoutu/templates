'use client'

export default function Error({
  error,
}: {
  error: Error & { digest?: string }
}) {
  return (
    <div className="flex flex-col items-center justify-center min-h-screen">
      <h2 className="text-2xl font-semibold mb-4">出错了！</h2>
      <p className="text-muted-foreground">{error.message}</p>
    </div>
  )
}
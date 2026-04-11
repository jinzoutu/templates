'use client'

import { useCallback, useState } from 'react'
import { createClient } from '@/lib/supabase/client'
import Image from 'next/image'

interface AvatarProps {
  uid: string | null
  url: string | null
  size: number
  onUpload: (url: string) => void
}

export default function Avatar({ uid, url, size, onUpload }: AvatarProps) {
  const supabase = createClient()
  const [uploading, setUploading] = useState(false)

  const uploadAvatar = useCallback(
    async (event: React.ChangeEvent<HTMLInputElement>) => {
      try {
        setUploading(true)

        if (!event.target.files || event.target.files.length === 0) {
          throw new Error('请选择要上传的图片。')
        }

        const file = event.target.files[0]
        const fileExt = file.name.split('.').pop()
        const filePath = `${uid}-${Math.random()}.${fileExt}`

        const { error: uploadError } = await supabase.storage
          .from('avatars')
          .upload(filePath, file)

        if (uploadError) {
          throw uploadError
        }

        onUpload(filePath)
      } catch (error) {
        alert('上传头像失败!')
      } finally {
        setUploading(false)
      }
    },
    [uid, supabase, onUpload]
  )

  const downloadImage = useCallback(async () => {
    try {
      const { data, error } = await supabase.storage.from('avatars').download(url!)
      if (error) {
        throw error
      }
      return URL.createObjectURL(data)
    } catch {
      return null
    }
  }, [url, supabase])

  const [avatarUrl, setAvatarUrl] = useState<string | null>(null)

  useCallback(() => {
    if (url) {
      downloadImage().then(setAvatarUrl)
    }
  }, [url, downloadImage])

  return (
    <div className="space-y-2">
      <label className="text-sm font-medium">头像</label>
      <div className="flex items-center gap-4">
        {url ? (
          <Image
            src={avatarUrl || ''}
            alt="Avatar"
            className="rounded-full border"
            width={size}
            height={size}
            style={{ height: size, width: size }}
          />
        ) : (
          <div
            className="rounded-full border bg-muted flex items-center justify-center"
            style={{ height: size, width: size }}
          >
            <span className="text-muted-foreground">无头像</span>
          </div>
        )}
        <div>
          <label
            htmlFor="avatar-upload"
            className="cursor-pointer rounded-md border border-input bg-background px-3 py-2 text-sm hover:bg-accent"
          >
            {uploading ? '上传中...' : '上传'}
          </label>
          <input
            id="avatar-upload"
            type="file"
            accept="image/*"
            onChange={uploadAvatar}
            disabled={uploading}
            className="hidden"
          />
        </div>
      </div>
    </div>
  )
}
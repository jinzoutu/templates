'use client'

import { useCallback, useEffect, useState } from 'react'
import { createClient } from '@/lib/supabase/client'
import { type User } from '@supabase/supabase-js'
import { useRouter } from 'next/navigation'
import Avatar from './avatar'

interface Profile {
  username: string
  full_name: string
  website: string
  avatar_url: string
}

export default function AccountForm({ user }: { user: User | null }) {
  const supabase = createClient()
  const router = useRouter()
  const [loading, setLoading] = useState(true)
  const [profile, setProfile] = useState<Profile>({
    username: '',
    full_name: '',
    website: '',
    avatar_url: '',
  })

  const getProfile = useCallback(async () => {
    try {
      setLoading(true)

      const { data, error, status } = await supabase
        .from('profiles')
        .select(`username, full_name, website, avatar_url`)
        .eq('id', user?.id)
        .single()

      if (error && status !== 406) {
        throw error
      }

      if (data) {
        setProfile({
          username: data.username || '',
          full_name: data.full_name || '',
          website: data.website || '',
          avatar_url: data.avatar_url || '',
        })
      }
    } catch (error) {
      alert('获取资料失败!')
    } finally {
      setLoading(false)
    }
  }, [user, supabase])

  useEffect(() => {
    getProfile()
  }, [user, getProfile])

  async function updateProfile({
    username,
    website,
    avatar_url,
  }: {
    username: string
    website: string
    avatar_url: string
  }) {
    try {
      setLoading(true)

      const { error } = await supabase.from('profiles').upsert({
        id: user?.id as string,
        full_name: profile.full_name,
        username,
        website,
        avatar_url,
        updated_at: new Date().toISOString(),
      })

      if (error) throw error
      alert('资料已更新!')
    } catch (error) {
      alert('更新资料失败!')
    } finally {
      setLoading(false)
    }
  }

  const handleSignOut = async () => {
    await supabase.auth.signOut()
    router.push('/login')
  }

  return (
    <div className="space-y-8">
      <div className="space-y-2">
        <label className="text-sm font-medium">邮箱</label>
        <input
          type="text"
          value={user?.email}
          disabled
          className="w-full rounded-md border border-input bg-muted px-3 py-2 text-sm"
        />
      </div>

      <Avatar
        uid={user?.id ?? null}
        url={profile.avatar_url}
        size={150}
        onUpload={(url) => {
          setProfile({ ...profile, avatar_url: url })
          updateProfile({ ...profile, avatar_url: url })
        }}
      />

      <div className="space-y-2">
        <label htmlFor="fullName" className="text-sm font-medium">
          姓名
        </label>
        <input
          id="fullName"
          type="text"
          value={profile.full_name || ''}
          onChange={(e) => setProfile({ ...profile, full_name: e.target.value })}
          className="w-full rounded-md border border-input bg-background px-3 py-2 text-sm"
        />
      </div>

      <div className="space-y-2">
        <label htmlFor="username" className="text-sm font-medium">
          用户名
        </label>
        <input
          id="username"
          type="text"
          value={profile.username || ''}
          onChange={(e) => setProfile({ ...profile, username: e.target.value })}
          className="w-full rounded-md border border-input bg-background px-3 py-2 text-sm"
        />
      </div>

      <div className="space-y-2">
        <label htmlFor="website" className="text-sm font-medium">
          网站
        </label>
        <input
          id="website"
          type="url"
          value={profile.website || ''}
          onChange={(e) => setProfile({ ...profile, website: e.target.value })}
          className="w-full rounded-md border border-input bg-background px-3 py-2 text-sm"
        />
      </div>

      <div className="flex gap-3">
        <button
          onClick={() => updateProfile(profile)}
          disabled={loading}
          className="flex-1 rounded-md bg-primary px-4 py-2 text-sm font-medium text-primary-foreground hover:bg-primary/90 disabled:opacity-50"
        >
          {loading ? '加载中...' : '更新资料'}
        </button>

        <button
          onClick={handleSignOut}
          className="rounded-md border border-input bg-background px-4 py-2 text-sm font-medium hover:bg-accent"
        >
          退出登录
        </button>
      </div>
    </div>
  )
}
# Component Conventions

## Component file structure

```typescript
// 1. Imports (external → internal → types)
import { useState } from 'react'
import { useUserQuery } from '@/features/users/api'
import type { User } from '@/entities/user'

// 2. Props types
interface UserCardProps {
  userId: string
  onEdit?: (user: User) => void
}

// 3. Component
export function UserCard({ userId, onEdit }: UserCardProps) { ... }
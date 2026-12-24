import type { ListParams } from './listParams.ts'

type Image = { url: string }

export type Idea = {
  id: number
  title: string
  published_at: string
  small_image: Image[]
  medium_image: Image[]
}

export type IdeaPage = {
  data: Idea[]
  meta: { from: number | null; to: number | null; total: number; last_page: number }
}

export async function fetchIdeas(
  { page, size, sort }: ListParams,
  signal: AbortSignal,
): Promise<IdeaPage> {
  const query = new URLSearchParams([
    ['page[number]', `${page}`],
    ['page[size]', `${size}`],
    ['append[]', 'small_image'],
    ['append[]', 'medium_image'],
    ['sort', sort],
  ])
  const response = await fetch(`/api/ideas?${query}`, {
    headers: { Accept: 'application/json' },
    signal,
  })
  if (!response.ok) throw new Error(`HTTP ${response.status}`)
  return response.json()
}

const blockedHost = '//assets.suitdev.com/'
const publicHost = '//suitmedia.static-assets.id/'

export const imageUrl = (image?: Image) =>
  image?.url.replace(blockedHost, publicHost)

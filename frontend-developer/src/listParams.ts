export const sizes = [10, 20, 50]
export const sorts = [
  { value: '-published_at', label: 'Newest' },
  { value: 'published_at', label: 'Oldest' },
]

export type ListParams = { page: number; size: number; sort: string }

export function parseParams(search: string): ListParams {
  const query = new URLSearchParams(search)
  const page = Number(query.get('page'))
  const size = Number(query.get('size'))
  const sort = query.get('sort')
  return {
    page: Number.isSafeInteger(page) && page > 0 ? page : 1,
    size: sizes.includes(size) ? size : sizes[0],
    sort: sorts.find(({ value }) => value === sort)?.value ?? sorts[0].value,
  }
}

export function toSearch({ page, size, sort }: ListParams) {
  return `?page=${page}&size=${size}&sort=${sort}`
}

export function pageNumbers(current: number, last: number) {
  const first = Math.max(1, Math.min(current - 2, last - 4))
  return Array.from({ length: Math.min(5, last) }, (_, i) => first + i)
}

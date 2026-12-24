import { useState } from 'react'
import { imageUrl, type Idea } from './api.ts'

const dateFormat = new Intl.DateTimeFormat('id-ID', { dateStyle: 'long' })

export function IdeaCard({ idea }: { idea: Idea }) {
  const [failed, setFailed] = useState(false)
  const src =
    imageUrl(idea.medium_image?.[0]) ?? imageUrl(idea.small_image?.[0])
  const date = new Date(idea.published_at?.replace(' ', 'T') ?? NaN)

  return (
    <article
      lang="id"
      className="h-full overflow-hidden rounded-lg bg-white shadow-md"
    >
      <div className="aspect-3/2 bg-neutral-200">
        {src && !failed && (
          <img
            src={src}
            alt=""
            loading="lazy"
            className="size-full object-cover"
            onError={() => setFailed(true)}
          />
        )}
      </div>
      <div className="p-5">
        {!Number.isNaN(date.getTime()) && (
          <time
            dateTime={idea.published_at?.slice(0, 10)}
            className="text-xs font-medium text-neutral-500 uppercase"
          >
            {dateFormat.format(date)}
          </time>
        )}
        <h2 className="mt-1 line-clamp-3 text-lg leading-snug font-medium wrap-anywhere">
          {idea.title}
        </h2>
      </div>
    </article>
  )
}

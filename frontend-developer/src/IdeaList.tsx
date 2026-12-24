import { useEffect, useRef, useState } from 'react'
import { fetchIdeas, type IdeaPage } from './api.ts'
import { IdeaCard } from './IdeaCard.tsx'
import {
  parseParams,
  sizes,
  sorts,
  toSearch,
  type ListParams,
} from './listParams.ts'
import { Pagination } from './Pagination.tsx'

const grid = 'mt-8 grid gap-6 sm:grid-cols-2 md:grid-cols-3 lg:mt-10 lg:grid-cols-4 lg:gap-y-10'

export function IdeaList() {
  const [params, setParams] = useState(() => parseParams(location.search))
  const [result, setResult] = useState<IdeaPage | 'loading' | 'error'>('loading')
  const [attempt, setAttempt] = useState(0)
  const topRef = useRef<HTMLElement>(null)

  useEffect(() => {
    const onPopState = () => {
      setResult('loading')
      setParams(parseParams(location.search))
    }
    window.addEventListener('popstate', onPopState)
    return () => window.removeEventListener('popstate', onPopState)
  }, [])

  useEffect(() => {
    const controller = new AbortController()
    fetchIdeas(params, controller.signal).then(
      (page) => {
        if (controller.signal.aborted) return
        const { last_page } = page.meta
        if (params.page > last_page) {
          const clamped = { ...params, page: last_page }
          history.replaceState(null, '', toSearch(clamped))
          setParams(clamped)
        } else setResult(page)
      },
      () => {
        if (!controller.signal.aborted) setResult('error')
      },
    )
    return () => controller.abort()
  }, [params, attempt])

  const change = (next: Partial<ListParams>) => {
    const updated = { ...params, page: 1, ...next }
    history.pushState(null, '', toSearch(updated))
    setResult('loading')
    setParams(updated)
  }

  const loaded = typeof result === 'object' ? result : null

  return (
    <section
      ref={topRef}
      aria-label="Ideas"
      aria-busy={result === 'loading'}
      className="mx-auto max-w-[1232px] scroll-mt-24 px-5 py-12"
    >
      <div className="flex flex-wrap items-center justify-between gap-4">
        <p role="status">
          {result === 'loading' && 'Loading ideas'}
          {loaded &&
            `Showing ${loaded.meta.from ?? 0} - ${loaded.meta.to ?? 0} of ${loaded.meta.total}`}
        </p>
        <div className="flex flex-wrap gap-x-8 gap-y-3">
          <Select
            label="Show per page:"
            width="w-34"
            value={params.size}
            options={sizes.map((size) => ({ value: size, label: `${size}` }))}
            onChange={(size) => change({ size: Number(size) })}
          />
          <Select
            label="Sort by:"
            width="w-43"
            value={params.sort}
            options={sorts}
            onChange={(sort) => change({ sort })}
          />
        </div>
      </div>

      {result === 'loading' && (
        <div className={grid} aria-hidden="true">
          {Array.from({ length: params.size }, (_, i) => (
            <div
              key={i}
              className="h-72 rounded-lg bg-neutral-200"
            />
          ))}
        </div>
      )}

      {result === 'error' && (
        <div role="alert" className="py-20 text-center">
          <p>Could not load ideas. Check your connection and try again.</p>
          <button
            type="button"
            className="mt-4 cursor-pointer rounded-full border border-neutral-400 px-6 py-2 hover:bg-neutral-100"
            onClick={() => {
              setResult('loading')
              setAttempt(attempt + 1)
            }}
          >
            Try again
          </button>
        </div>
      )}

      {loaded?.data.length === 0 && (
        <p className="py-20 text-center">No ideas yet.</p>
      )}

      {loaded && loaded.data.length > 0 && (
        <>
          <ul className={grid}>
            {loaded.data.map((idea) => (
              <li key={idea.id}>
                <IdeaCard idea={idea} />
              </li>
            ))}
          </ul>
          <Pagination
            page={params.page}
            last={loaded.meta.last_page}
            onChange={(page) => {
              change({ page })
              topRef.current?.scrollIntoView()
            }}
          />
        </>
      )}
    </section>
  )
}

type SelectProps = {
  label: string
  width: string
  value: string | number
  options: { value: string | number; label: string }[]
  onChange: (value: string) => void
}

function Select({ label, width, value, options, onChange }: SelectProps) {
  return (
    <label className="flex items-center gap-3">
      {label}
      <span className="relative">
        <select
          value={value}
          onChange={(event) => onChange(event.target.value)}
          className={`${width} cursor-pointer appearance-none rounded-full border border-neutral-400 bg-white py-2 pr-9 pl-5`}
        >
          {options.map((option) => (
            <option key={option.value} value={option.value}>
              {option.label}
            </option>
          ))}
        </select>
        <span
          aria-hidden="true"
          className="pointer-events-none absolute inset-y-0 right-4 grid place-items-center text-xs"
        >
          ▼
        </span>
      </span>
    </label>
  )
}

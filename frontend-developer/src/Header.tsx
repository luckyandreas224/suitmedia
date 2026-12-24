import { useEffect, useState } from 'react'

type Props = { menu: string[]; active: string }

export function Header({ menu, active }: Props) {
  const [scroll, setScroll] = useState<'top' | 'up' | 'down'>('top')
  const [open, setOpen] = useState(false)

  useEffect(() => {
    let last = window.scrollY
    const onScroll = () => {
      const y = window.scrollY
      if (y <= 0) setScroll('top')
      else if (y !== last) setScroll(y > last ? 'down' : 'up')
      last = y
    }
    window.addEventListener('scroll', onScroll, { passive: true })
    return () => window.removeEventListener('scroll', onScroll)
  }, [])

  return (
    <header
      className={`fixed inset-x-0 top-0 z-10 text-white transition duration-300 focus-within:translate-y-0 motion-reduce:transition-none ${
        scroll === 'down' && !open ? '-translate-y-full' : ''
      } ${scroll === 'top' ? 'bg-brand' : 'bg-brand/85 backdrop-blur-sm'}`}
    >
      <div className="mx-auto flex max-w-[1232px] flex-wrap items-center justify-between px-5 py-3 md:py-[25px]">
        <a href="/ideas">
          <img src="/logo.png" alt="Suitmedia" width="125" height="50" />
        </a>
        <button
          type="button"
          className="size-11 text-2xl md:hidden"
          aria-label="Menu"
          aria-expanded={open}
          aria-controls="menu"
          onClick={() => setOpen(!open)}
        >
          <span aria-hidden="true">{open ? '✕' : '☰'}</span>
        </button>
        <nav
          id="menu"
          aria-label="Main"
          className={`w-full md:block md:w-auto ${open ? '' : 'hidden'}`}
        >
          <ul className="flex flex-col md:flex-row md:gap-6">
            {menu.map((item) => (
              <li key={item}>
                <a
                  href={`/${item.toLowerCase()}`}
                  aria-current={item === active ? 'page' : undefined}
                  className="inline-block border-b-3 border-transparent py-2 hover:border-white/60 aria-[current=page]:border-white"
                >
                  {item}
                </a>
              </li>
            ))}
          </ul>
        </nav>
      </div>
    </header>
  )
}

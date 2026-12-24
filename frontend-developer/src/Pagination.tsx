import { pageNumbers } from './listParams.ts'

type Props = { page: number; last: number; onChange: (page: number) => void }

const button =
  'grid size-9 cursor-pointer place-items-center rounded-md hover:bg-neutral-100 disabled:cursor-default disabled:text-neutral-300 disabled:hover:bg-transparent aria-[current=page]:bg-brand aria-[current=page]:text-white'

export function Pagination({ page, last, onChange }: Props) {
  const step = (label: string, symbol: string, target: number, disabled: boolean) => (
    <li>
      <button
        type="button"
        aria-label={label}
        disabled={disabled}
        className={`${button} text-xl`}
        onClick={() => onChange(target)}
      >
        {symbol}
      </button>
    </li>
  )

  return (
    <nav aria-label="Pagination" className="mt-14">
      <ul className="flex justify-center font-medium sm:gap-1">
        {step('First page', '«', 1, page === 1)}
        {step('Previous page', '‹', page - 1, page === 1)}
        {pageNumbers(page, last).map((number) => (
          <li key={number}>
            <button
              type="button"
              aria-label={`Page ${number}`}
              aria-current={number === page ? 'page' : undefined}
              className={button}
              onClick={() => onChange(number)}
            >
              {number}
            </button>
          </li>
        ))}
        {step('Next page', '›', page + 1, page === last)}
        {step('Last page', '»', last, page === last)}
      </ul>
    </nav>
  )
}

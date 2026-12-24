import { useEffect, useRef } from 'react'

type Props = { image: string; title: string; subtitle?: string }

export function Banner({ image, title, subtitle }: Props) {
  const imageRef = useRef<HTMLImageElement>(null)
  const textRef = useRef<HTMLDivElement>(null)

  useEffect(() => {
    if (matchMedia('(prefers-reduced-motion: reduce)').matches) return
    const moveLayers = () => {
      const y = Math.min(window.scrollY, window.innerHeight)
      imageRef.current!.style.transform = `translateY(${y * 0.5}px)`
      textRef.current!.style.transform = `translateY(${y * 0.25}px)`
    }
    moveLayers()
    window.addEventListener('scroll', moveLayers, { passive: true })
    return () => window.removeEventListener('scroll', moveLayers)
  }, [])

  return (
    <section className="relative mt-[74px] flex h-72 items-center justify-center overflow-hidden bg-neutral-800 text-center text-white [clip-path:polygon(0_0,100%_0,100%_66%,0_100%)] md:mt-[100px] md:h-[376px]">
      <img
        ref={imageRef}
        src={image}
        alt=""
        fetchPriority="high"
        className="absolute inset-0 size-full object-cover"
      />
      <div className="absolute inset-0 bg-black/40" />
      <div ref={textRef} className="relative px-5 pb-10">
        <h1 className="text-4xl md:text-5xl">{title}</h1>
        {subtitle && <p className="mt-1 md:text-xl">{subtitle}</p>}
      </div>
    </section>
  )
}

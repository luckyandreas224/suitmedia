import { Banner } from './Banner.tsx'
import { Header } from './Header.tsx'
import { IdeaList } from './IdeaList.tsx'

const banner = {
  image: '/banner.webp',
  title: 'Ideas',
  subtitle: 'Where all our great things begin',
}

const menu = ['Work', 'About', 'Services', 'Ideas', 'Careers', 'Contact']

export function App() {
  const page =
    menu.find((item) => `/${item.toLowerCase()}` === location.pathname) ??
    'Ideas'

  return (
    <>
      <Header menu={menu} active={page} />
      <main>
        {page === 'Ideas' ? (
          <>
            <Banner {...banner} />
            <IdeaList />
          </>
        ) : (
          <Banner image={banner.image} title={page} />
        )}
      </main>
    </>
  )
}

import { Header } from './Header.tsx'

const menu = ['Work', 'About', 'Services', 'Ideas', 'Careers', 'Contact']

export function App() {
  const page =
    menu.find((item) => `/${item.toLowerCase()}` === location.pathname) ??
    'Ideas'

  return <Header menu={menu} active={page} />
}

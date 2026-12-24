# Suitmedia frontend test

Name: Lucky Andreas

Email: lucky.andreas@binus.ac.id

## Question 1

Buatlah sebuah halaman list sesuai design terlampir

- Built with React, TypeScript, Vite and Tailwind CSS
- Page, size and sort are stored in the URL, so they survive a refresh

## Run

Needs Node 24 or newer.

```sh
npm install
npm run dev
```

## Structure

```
src/
  App.tsx          menu, active page and banner content
  Header.tsx       fixed header, hides on scroll down
  Banner.tsx       slanted banner with parallax
  IdeaList.tsx     sort, show per page, loading, empty and error states
  IdeaCard.tsx     thumbnail, date and title
  Pagination.tsx   page buttons
  listParams.ts    reads and writes page, size and sort in the URL
  api.ts           request to /api/ideas
```

## Deploy

Import the repository in Vercel with the default Vite settings. `vercel.json` proxies `/api` to
`https://suitmedia-backend.suitdev.com`, and `vite.config.ts` does the same in development.

Thumbnail links from the API return 403, so `api.ts` loads the same files from
`suitmedia.static-assets.id`.

## Screenshots

| Desktop | Mobile |
| --- | --- |
| <img src="docs/desktop.png" width="600" alt="Ideas page on desktop with four cards per row"> | <img src="docs/mobile.png" width="200" alt="Ideas page on a phone with one card per row"> |

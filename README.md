# Suitmedia frontend test

Ideas list page built with React, TypeScript, Vite and Tailwind CSS.

## Run

Needs Node 24 or newer. The API does not need a key.

```sh
npm install
npm run dev
```

## Check

```sh
npm run lint
npm test
npm run build
```

## Deploy

Import the repository in Vercel with the default Vite settings. `vercel.json` proxies `/api` to
`https://suitmedia-backend.suitdev.com`, the same way `vite.config.ts` does in development.
Other hosts need the same rewrite.

## Notes

- Page, size and sort are stored in the URL, so they survive a refresh.
- The banner image, title and subtitle are set in `src/App.tsx`. The slanted edge is CSS.
- Thumbnail links from the API return 403, so `src/api.ts` loads the same files from
  `suitmedia.static-assets.id`.
- The brief only covers the Ideas page. The other menu items show a banner with their title.

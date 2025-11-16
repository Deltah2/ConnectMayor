Deploying CONNECT (Vite + React + Supabase) to Netlify

Quick plan
1) Build the site (Vite) and let Netlify serve the `dist` folder.
2) Configure environment variables in Netlify (Supabase keys).
3) (Optional) Connect GitHub for automatic deploys.

Manual one-off deploy (useful for testing)
- Locally build:

```bash
npm install
npm run build
```

- Drag the `dist` folder in the Netlify web UI (Sites > New site > Drag and drop) or use the Netlify CLI:

```bash
npm i -g netlify-cli
netlify login
netlify deploy --dir=dist --prod
```

Netlify recommended setup (Git-based, automatic)
- Push your repo to GitHub.
- In Netlify: New site > Import from Git > select repository > build settings:
  build command: `npm run build`
  publish directory: `dist`

Environment variables (required)
- In Netlify site dashboard > Site settings > Build & deploy > Environment:
  - `VITE_SUPABASE_URL` (value: your Supabase project URL)
  - `VITE_SUPABASE_ANON_KEY` (value: your anon/public key)

Notes and troubleshooting
- The repo's `netlify.toml` already sets `publish = "dist"` and adds an SPA redirect for `index.html`.
- If you see port errors, Netlify builds are run on CI — they don't need a running `vite` dev server.
- If deploying from GitHub Actions, pass the two VITE_* variables as Netlify site env or as secrets in the workflow.

Optional: GitHub Action (short)
- Add a workflow that runs `npm ci`, `npm run build` and uses `netlify/actions/cli` or the Netlify GitHub App to publish.

If you want, I can:
- Add a GitHub Actions workflow file to the repository that builds and deploys to Netlify (you must provide a Netlify deploy token or set up the Netlify GitHub integration).
- Or walk you step-by-step through Netlify UI screenshots and exact buttons to press.

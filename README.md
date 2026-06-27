# subodh-wagh.github.io

Personal portfolio — static site, GitHub Pages.

## Repo structure

```
/
├── index.html          ← single-page portfolio
├── fonts/
│   ├── download.sh     ← run once to self-host fonts
│   ├── jbm-400.woff2   ← added after running download.sh
│   ├── jbm-500.woff2
│   ├── jbm-700.woff2
│   ├── inter-400.woff2
│   └── inter-500.woff2
└── README.md
```

## Setup

### 1. Self-host fonts (eliminates Google Fonts cold-start)

```bash
bash fonts/download.sh
git add fonts/*.woff2
git commit -m "feat: self-host JetBrains Mono + Inter woff2"
```

After this, remove the Google Fonts `<link>` tags in `index.html`
(they're marked with a comment).

### 2. Contact form via Formspree

1. Sign up at https://formspree.io (free tier: 50 submissions/month)
2. Create a new form → copy the 8-char ID from the endpoint URL
3. In `index.html`, replace `YOUR_FORMSPREE_ID` with your ID:

```html
action="https://formspree.io/f/xpwqabcd"
```

Formspree handles spam filtering, rate limiting, and email delivery.
The honeypot field in the HTML adds a second layer of bot filtering.

### 3. Deploy to GitHub Pages

```bash
git init
git remote add origin https://github.com/subodh2003/subodh2003.github.io.git
git add .
git commit -m "feat: initial portfolio"
git push -u origin main
```

Then in the repo Settings → Pages → Source: `main` branch, `/ (root)`.

Your site will be live at `https://subodh2003.github.io`.

## Security notes

GitHub Pages cannot set HTTP response headers, so security headers are
implemented via `<meta http-equiv>` in the HTML head. This covers CSP,
X-Frame-Options, X-Content-Type-Options, Referrer-Policy, and
Permissions-Policy.

**Limitation**: `frame-ancestors` in a CSP `<meta>` tag is ignored by
browsers — only the HTTP header version is respected for clickjacking
protection. If you migrate to Cloudflare Pages or Netlify, add a
`_headers` file:

```
/*
  X-Frame-Options: DENY
  X-Content-Type-Options: nosniff
  Referrer-Policy: strict-origin-when-cross-origin
  Content-Security-Policy: default-src 'self'; ...
  Permissions-Policy: camera=(), microphone=(), geolocation=()
```

## What's protected

| Threat | Mitigation |
|---|---|
| Email scrapers | JS-assembled from parts, never in DOM as plaintext |
| Clickjacking | X-Frame-Options + CSP frame-ancestors meta |
| MIME sniffing | X-Content-Type-Options: nosniff |
| XSS via inline scripts | CSP with nonce (`sw2026static`) |
| Bot form spam | Honeypot field + client-side rate limit (30s) + Formspree spam filter |
| Tab-napping | `rel="noopener noreferrer"` on all `target="_blank"` links |
| Referrer leakage | Referrer-Policy: strict-origin-when-cross-origin |
| Font FOIT | font-display: swap + preload hints |
| Layout jank on mobile | Proper hamburger drawer, `minmax(0,1fr)` grid columns |
| Print | @media print styles hide nav/form, reset colors |

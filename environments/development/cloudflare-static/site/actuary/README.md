# Mengleang Sreang Portfolio

Actuarial Manager — Pricing, Valuation &amp; IFRS 17 portfolio landing page

## Run with Docker

```bash
docker compose up -d --build
```

The host binds `127.0.0.1:9112` to the container on `8080`

Host Nginx can reverse proxy to:

```nginx
proxy_pass http://127.0.0.1:9112;
```

No Nginx runs inside the container

## Run without Docker

```bash
./serve.sh
```

Then open `http://127.0.0.1:9112`

## Notes

Profile photo is stored locally under `images/` (extracted from the source resume).
Content is sourced from the "Application for Pricing Manager — Mengleang Sreang" resume.


## V5 browser compatibility
- Uses a cache-busted `main-v5.css` filename so browsers such as Brave do not reuse an older stylesheet.
- Critical first-viewport console styles are duplicated inline in `index.html` as a fallback for stale/partial stylesheet caching.
- Added WebKit-prefixed backdrop-filter fallbacks and removed a non-essential mask dependency.

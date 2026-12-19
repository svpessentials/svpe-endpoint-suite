# SVPE Endpoint Suite — website

Static marketing site for **SVPE Endpoint Suite** (SVPE Essentials).

## Live

- GitHub repo: <https://github.com/svpessentials/svpe-endpoint-suite>
- GitHub Pages: <https://svpessentials.github.io/svpe-endpoint-suite/>
- Intended production URL: `https://suite.svpessentials.in` (or `endpoint.svpessentials.in`)

## Files

```
index.html      landing page (hero, platform, capabilities, management, security, CTA)
styles.css      theme + responsive layout
app.js          mobile menu + footer year
netlify.toml    static publish config (publish = ".")
```

No build step. Publish directory is the repo root.

## Deploy on Netlify (custom domain on svpessentials.in)

1. Netlify → **Add new site** → **Import an existing project** → **GitHub**.
2. Pick `svpessentials/svpe-endpoint-suite`.
3. Build command: *(none)* — Publish directory: `.`
4. Deploy, then **Domain settings** → **Add a domain** → `suite.svpessentials.in`.
   DNS for `svpessentials.in` is already on Netlify DNS, so the record is created automatically.
5. Optional: enable HTTPS (Netlify provisions the certificate for free).

## Update the site

```powershell
cd "D:\SVPE_AV C\SVPE_AV\deploy\website"
git add -A
git commit -m "site: <what changed>"
git push
```

Netlify redeploys automatically once the GitHub repo is connected; GitHub Pages
redeploys on every push to `main` too.

## Local preview

Open `index.html` directly, or:

```powershell
python -m http.server 8080
```

## Before going public

- Confirm the contact address in `index.html` (`contact@svpessentials.in`).
- Add real screenshots/product tour if available.
- Keep the kernel pre-execution disclaimer accurate (lab/test-signed only today).

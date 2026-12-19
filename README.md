# SVPE Endpoint Suite — ep.svpessentials.in (Netlify live)

Deployable source of **ep.svpessentials.in**: the SVPE Endpoint Suite marketing
website plus the SVPE Endpoint cloud API (YARA rules feed + telemetry).

**Live**

- Production URL: `https://ep.svpessentials.in`
- Netlify URL: `https://svpe-ep.netlify.app`
- Netlify project: `svpe-ep` (team `SVPE` / `svpessentials`)
- GitHub mirror: <https://github.com/svpessentials/svpe-endpoint-suite>
- GitHub Pages: <https://svpessentials.github.io/svpe-endpoint-suite/>

**Endpoints (verified 2026-12-09)**

| Method | Path | Result |
|---|---|---|
| GET | `/api/health` | `{"ok":true,"service":"SVPE Endpoint API",...}` |
| GET | `/api/rules.yar` | YARA feed (`application/octet-stream`) |
| GET | `/api/telemetry` | `{"ok":true,"service":"SVPE Telemetry API",...}` |
| POST | `/api/telemetry` | `{"ok":true,"received":true,...}` |

The main website (`https://svpessentials.in`, project `svpe`) is unchanged.

## Layout

```
deploy/netlify/
  index.html                     SVPE Endpoint Suite landing page
  styles.css                     theme + responsive layout
  app.js                         mobile menu + footer year
  netlify.toml                   publish=., functions=netlify/functions, redirects, headers
  api/rules.yar                  static YARA feed (served at /api/rules.yar)
  netlify/functions/health.js    /api/health  (via redirect)
  netlify/functions/telemetry.js /api/telemetry (via redirect)
  README.md
```

## Deploy from GitHub (LINKED — automatic)

Netlify project `svpe-ep` is linked to `svpessentials/svpe-endpoint-suite`
(branch `main`, base directory empty, build command empty, publish `.`,
functions `netlify/functions`). Auto publishing is on: every push to `main`
triggers a production deploy of ep.svpessentials.in.

```powershell
cd "D:\SVPE_AV C\SVPE_AV\deploy\website"   # git mirror of this folder
git add -A
git commit -m "site: <change>"
git push origin main
```

Edit `deploy/netlify/` and mirror it to `deploy/website/` before pushing
(`deploy/website` is the GitHub working copy).

## Manual zip deploy (fallback, no Git needed)

1. `tar -a -c -f deploy\svpe-ep-site.zip -C deploy\netlify *`
   (contents must be at the zip root, not inside a `netlify\` folder).
2. Netlify project `svpe-ep` -> **Deploys** -> drag the zip onto the drop area.
3. Keep `netlify.toml` **UTF-8 without BOM** — a BOM makes Netlify fail with
   `Invalid TOML document: only letter, numbers, dashes and underscores are allowed in keys`.

## Isolation from the main website

Project `svpe` (svpessentials.in business site) is a separate Netlify project
and was not modified. Only `svpe-ep` (ep.svpessentials.in) is linked to
`svpe-endpoint-suite`.

## DNS / domain

DNS for `svpessentials.in` is managed by **Netlify DNS** (zone in team `svpessentials`,
nameservers `dns1-4.p03.nsone.net`). GoDaddy only holds the registration.

- `svpessentials.in`, `www` -> project `svpe` (main site)
- `ep.svpessentials.in` -> project `svpe-ep` (this site + API), record type `NETLIFY`

When a subdomain is added to a project in the same team/zone, Netlify creates the
record automatically ("Good news! svpessentials.in is already on Netlify DNS").
No manual CNAME is required.

## AV configuration

Defaults in the app already point here:

- `SVPE_AV/SVPE_AV.cpp` -> `ep.svpessentials.in/api/rules.yar`, `.../api/telemetry`
- `SVPE_Client/SVPE_Client.cpp` -> `CLT_RULES_URL = https://ep.svpessentials.in/api/rules.yar`
- `SVPE_AV/SVPE_ServerEngine.h` -> `RULES_URL = https://ep.svpessentials.in/api/rules.yar`

Override at runtime in `svpe_controlplane.ini`:

```ini
[Cloud]
RulesUrl=https://ep.svpessentials.in/api/rules.yar
TelemetryUrl=https://ep.svpessentials.in/api/telemetry
```

If the call fails, the AV falls back to the cached local `rules.yar`, so scanning
never depends on the network.

## Notes

- The telemetry function acknowledges and logs only; no database. Add Netlify Blobs
  or Supabase (free tier) later if you want dashboards.
- Do not commit or share Netlify passwords. Use the dashboard or an invite.

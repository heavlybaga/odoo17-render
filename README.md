# odoo17-render

Lightweight Render-ready template to deploy **Odoo 17 Community Edition** on Render.com.

**Maintainer / Owner**: heavlybaga@gmail.com

## What this template does
- On first start Render will **clone Odoo 17** from the official GitHub repository.
- A managed PostgreSQL database will be provisioned by Render (declared in `render.yaml`).
- The `start.sh` script installs Python dependencies and launches Odoo using the built-in Werkzeug server.
- Place custom/community addons in the `addons/` folder.

## Quick deploy steps (non-GitHub users)
1. Create a free account on https://render.com and sign in.
2. Fork or upload this repository to GitHub (Render imports from GitHub).  
   *If you don't have GitHub experience, you can create a new repository and drag-and-drop the ZIP contents after unzipping.*
3. In Render dashboard click **New + → Import from GitHub** and choose your repo.
4. Render will detect `render.yaml` and create the PostgreSQL service automatically.
5. Deploy the web service. When the DB is created, Render injects DB credentials as env vars into the web service.
6. After deploy (5–10 minutes) open your `.onrender.com` URL and finish Odoo setup (admin password, database name, first user).

## Notes & tips
- Free Render web services may sleep when idle; data persists in the managed PostgreSQL.
- To install custom addons: add them into `addons/` and push to GitHub (or upload), then redeploy.
- For production use on higher traffic, increase workers and use a paid Render plan.


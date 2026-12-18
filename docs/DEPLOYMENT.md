# Deployment: live and test

`main` is the live version, `dev` (or the branch under test) is the test version. The agent tells the owner what to open, install or reload.

| Project type | Live (`main`) | Test (`dev` / feature branch) |
|---|---|---|
| Web app / PWA | project domain | hosted test URL, bookmark or install as PWA on iPhone (both live and test) |
| Mac app | GitHub Release | local build, agent says where it is |
| WoW addon | CurseForge | `Interface/AddOns` folder on the dev branch, `/reload` in game |
| Android app | release build / store | debug build, agent says where to get it |

## Web hosting

- Public repo → **GitHub Pages**. Private repo → **Netlify**. The agent checks the repo visibility and recommends accordingly.
- **Live URL:** `<project>.<owner domain>`, the domain is set in `project.config.yaml → hosting.domain`. Never hard-code a personal domain in the rules.
  The agent gives the owner a **clickable link** to the registrar's DNS settings (Namecheap) and the exact record to add, for every new project.
- **Test URL:** use the Netlify (or Pages) default URL for `dev`; no custom domain needed. Netlify: production branch = `main`, branch deploy = `dev`.
- For every new project the agent hands over a short checklist with direct links: DNS record, hosting site, production branch, test URL, PWA install on iPhone.

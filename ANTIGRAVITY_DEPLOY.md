# Google Antigravity Deployment Prompt (`gh` CLI Ready)

Extract `kent_ro_bracket_v2_1.zip`, open the extracted `kent-ro-prefilter-bracket` folder in Google Antigravity, and paste the prompt below:

```text
You are working inside the extracted `kent-ro-prefilter-bracket` project folder on my PC, where Git and GitHub CLI (`gh`) are already authenticated under my account (`tumesh007`).

Execute the following tasks step-by-step without modifying the calibrated v2.1 CAD dimensions:
1. Verify all required files exist in the repo root: `index.html`, `kent_ro_bracket.scad`, `kent_ro_bracket.json`, `README.md`, `.nojekyll`, and `docs/dimension_blueprint.png`.
2. Audit `index.html` locally (open/lint check) to ensure zero external CDN dependencies, valid JavaScript syntax, and clean layout on desktop and mobile. Do NOT move `index.html` into a subfolder — keep it at the repository root so GitHub Pages serves the interactive 3D CAD web app directly.
3. Add a lightweight GitHub link button in the top-right or sidebar footer of `index.html` pointing to `https://github.com/tumesh007/kent-ro-prefilter-bracket` so visitors can grab the `.scad` presets and README directly.
4. Initialize a Git repository on branch `main`, commit all files with message: `Initial commit: Kent 10-inch (3/8" port) RO pre-filter bracket v2.1 CAD & web app`.
5. Use `gh repo create tumesh007/kent-ro-prefilter-bracket --public --source=. --remote=origin --push --description "Parametric support-free 3D-printed PETG wall bracket & interactive 3D CAD generator for Kent 10-inch (3/8-inch port) RO pre-filter housings"`.
6. Enable GitHub Pages from branch `main` root (`/`) using `gh api -X POST repos/tumesh007/kent-ro-prefilter-bracket/pages -f source[branch]=main -f source[path]=/` (or update via `-X PUT` if already enabled).
7. Poll `gh api repos/tumesh007/kent-ro-prefilter-bracket/pages --jq '.status, .html_url'` until deployment completes and report the live URL (`https://tumesh007.github.io/kent-ro-prefilter-bracket/`) and repo URL.
```

# Google Antigravity Deployment Prompt (v2.5 Fit-Verified — `gh` CLI Ready)

Extract `kent_ro_bracket_v2_5.zip`, open the extracted `kent-ro-prefilter-bracket` folder in Google Antigravity, and paste the prompt below:

```text
You are working inside the extracted `kent-ro-prefilter-bracket` (v2.5 fit-verified) project folder on my PC. Git and GitHub CLI (`gh`) are already installed and authenticated under `tumesh007`.

Execute the following tasks step-by-step without altering the fit-verified v2.5 CAD dimensions (`bowl_collar_od = 114.6`, `bowl_body_od = 98.0`, `fit_clearance = 1.4`, `notch_wide_width = 13.4`, `notch_wide_depth = 2.0`, `notch_narrow_width = 7.0`, `notch_total_depth = 8.5`, `screw_spacing = 38.0`, `keyhole_x_play = 0.6`, `screw_shaft_d = 4.5`, `screw_head_d = 9.2`, `keyhole_pocket_d = 3.5`):
1. Verify all files are present at the repository root: `index.html`, `kent_ro_bracket.scad`, `kent_ro_bracket.json`, `README.md`, `.nojekyll`, `ANTIGRAVITY_DEPLOY.md`, and `docs/dimension_blueprint.png`. Keep `index.html` at the repo root (do NOT move it into a subfolder) so GitHub Pages serves the interactive 3D CAD web app directly.
2. Run a local syntax and rendering audit on `index.html` to verify zero external CDN dependencies, valid JavaScript, clean desktop/mobile responsive layout, and working `Full Bracket v2.5` + `12-Min T-Notch Wafer` modes.
3. Initialize a Git repository on branch `main` (or stage changes if already initialized), commit all files with message: `Release v2.5: Fit-verified Kent 10-inch (3/8" port) RO bracket with 2-level T-notches & web app`.
4. Create and push the public GitHub repository using `gh`:
   `gh repo create tumesh007/kent-ro-prefilter-bracket --public --source=. --remote=origin --push --description "Parametric support-free PETG 3D-printed wall bracket with 2-level T-notches & interactive 3D CAD web app for Kent 10-inch (3/8-inch port) RO pre-filter housings"`
   (If the repo already exists, run `git push -u origin main` instead.)
5. Enable GitHub Pages from branch `main` root (`/`):
   `gh api -X POST repos/tumesh007/kent-ro-prefilter-bracket/pages -f source[branch]=main -f source[path]=/`
   (If Pages is already enabled, update via `-X PUT`.)
6. Poll `gh api repos/tumesh007/kent-ro-prefilter-bracket/pages --jq '.status, .html_url'` until deployment finishes, verify HTTP 200 on the live site, and report both `https://tumesh007.github.io/kent-ro-prefilter-bracket/` and `https://github.com/tumesh007/kent-ro-prefilter-bracket`.
```

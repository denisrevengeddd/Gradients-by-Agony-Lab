# Gradients — True-Arc Path Debugger

**CSS interpolates blind. This shows the path.**

`linear-gradient(in oklch, …)` already fixes the muddy middle for most color pairs — that
line is in the browser, and it is not what this tool competes with. What CSS does not do
is show you the path it takes, tell you what breaks on the way, or hand the result to
tools that have never heard of OKLCH.

That is the gap this fills.

## What it does

- **Four ramps, side by side, on one pair of endpoints.** Linear sRGB (CSS default),
  OKLab chord (`in oklab`), OKLCH native (`in oklch`), and the True-Arc detour. Click a
  baseline name to focus it in the 3D viewport.
- **A 3D RGB cube you can orbit.** Voxel field, gray axis, the arc as a colored tube,
  the focused baseline as a dashed path. Click any voxel to set A, B, or drop a pin.
- **Telemetry on the ramp you actually export.** Minimum chroma is measured on the baked
  stops after browser interpolation — not on an idealised continuous curve. The
  difference is reported as `BAKE LOSS`, and one button resolves it.
- **Gamut clipping you can act on.** `CLIP` opens the list of stops whose requested
  chroma exceeded sRGB, shows requested → delivered, and fits the chroma slider to the
  largest value that survives the bake.
- **WCAG before export, not after.** Minimum contrast against white and black across the
  whole arc, so text over the middle stop is a decision, not a production surprise.
- **Curve pins.** Drop up to eight points anywhere in the cube; the path is a centripetal
  Catmull-Rom chain through them. Pins near the gray axis produce intentional dips.
- **Export where OKLCH does not exist.** Baked CSS, SVG `<linearGradient>`, native
  `in oklch`, DTCG design tokens with CSS custom properties, an editable native
  approximation, and a proof-card PNG.

## Run locally

Open `index.html`. It works from `file://` with a CDN fallback.

For offline use and installability, double-click `setup.bat` (Windows) or run:

```bash
mkdir -p vendor
curl -fsSL "https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js" -o vendor/three.min.js
curl -fsSL "https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js/controls/OrbitControls.js" -o vendor/OrbitControls.js
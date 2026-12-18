# Web app / PWA

Applies when: `project.type` is `web-app` or `pwa`.

## Form factors (all must work, no horizontal scroll, nothing cut off)

| Device | Viewport to test |
|---|---|
| iPhone | portrait and landscape, safe areas (notch, home indicator) |
| iPad | portrait and landscape, split view |
| Desktop 16:9 | 1920×1080 |
| Ultrawide UWQHD 21:9 | 3440×1440: use the width (do not stretch a phone layout), cap line lengths |

## Browsers

Current versions of Safari (macOS, iOS), Chrome, Edge, Firefox. Use feature detection; no browser-specific hacks without a comment saying why.

## PWA

Manifest, icons, offline shell, install prompt. `TODO(owner)`: bring the existing PWA rules (BOARD T-001).

Input and settings: see `input.md`, `controller.md`, `settings-page.md`.

# Geexy0 GitHub Profile Design

**Date:** 2026-12-02  
**Repo:** `Geexy0/Geexy0` (special profile README)  
**Brand:** Geexy  
**Status:** Approved for planning

## Goal

Ship a polished GitHub profile README with an **event-horizon** aesthetic: cybersecurity as the story, space / blackhole as the look. Readable and professional — not a badge farm.

## Constraints

- Account handle and brand: **Geexy** / `Geexy0`
- Domain focus: cybersecurity (authorized / supervised tooling)
- Aesthetic intensity: **Event horizon** (cosmic throughout, still pro)
- Approach: **static cosmic shell + light telemetry** (option 1 + restrained 2)
- Featured orbit: Blazar (upcoming teaser), genesis, SDR
- Out of scope: visitor counters, typing GIF banners, trophy boards, emoji walls, maximal widget stacks

## Information architecture (top → bottom)

1. **Hero banner** — custom dark SVG in `assets/`; wordmark **Geexy**; subtitle `cybersecurity · systems · deep space`; soft accretion-disk / event-horizon motif
2. **About** — 2–3 sentences: security engineer, supervised offensive tooling + RF/OSINT systems, authorized targets only; astrophysics as aesthetic through-line
3. **Featured orbit** — three items:
   - **Blazar** — badge `Upcoming`; supervised pentesting agent (recon → gated exploitation → attack routes); public preview coming; no private-repo dump
   - **genesis** — local OSINT workstation; link only if a public repo URL exists at ship time, otherwise title + blurb only
   - **SDR** — PortaPack H4M + HackRF cyber-deck; RX-first recon, lab-gated TX (link to `Geexy0/SDR`)
4. **Telemetry** — one dark strip: `github-readme-stats` + top languages; transparent/dark theme; `hide_rank=true`; centered single row
5. **Stack** — compact tech row only for real public work: Rust · Python · C/C++ · C# · FastAPI · React
6. **Signal** — minimal links (GitHub profile now; optional extras later)

## Visual system

| Token | Value / intent |
|-------|----------------|
| Void background | `#0B0E14` |
| Deep navy | `#12182A` |
| Accent | Thin cyan → violet accretion glow (restrained, not purple-on-white soup) |
| Text | High-contrast white / muted gray |
| Banner | Full-width SVG; brand-scale wordmark; subtle horizon ring/disk, not cartoon |
| Speckles | Muted starfield in SVG only |

## Copy tone (approved draft)

> Security engineer who builds supervised offensive tooling and RF/OSINT systems. Authorized targets only. Drawn to the same things as astrophysics — signals in the dark, hard constraints, long horizons.

Blazar card copy emphasizes **upcoming public preview**, not current private internals.

## Repo layout

```
Geexy0/
├── README.md                 # profile README rendered on github.com/Geexy0
├── assets/
│   └── banner.svg            # hero (and any other static art)
└── docs/superpowers/specs/   # design + plans
```

## Delivery notes

- Create GitHub repo `Geexy0/Geexy0` (public) and push `main` with `README.md` at root so GitHub surfaces it on the profile
- Prefer committed SVG assets over hotlinked decorative images (except the agreed stats widgets)
- Stats widgets are the only intentional third-party image dependency; keep them to one row

## Success criteria

- Profile reads as one composition: cyber story + cosmic look
- Featured section makes Blazar’s upcoming status obvious
- Dark GitHub UI + transparent stats feel intentional, not bolted on
- No clutter from counters, trophy boards, or badge spam

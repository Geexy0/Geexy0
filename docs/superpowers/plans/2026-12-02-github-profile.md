# Geexy0 GitHub Profile Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ship a polished `Geexy0/Geexy0` profile README with an event-horizon aesthetic, featured cyber projects, and one restrained stats strip.

**Architecture:** Special profile repo with a committed SVG hero in `assets/banner.svg`, a single root `README.md` for layout/copy/widgets, and a small shell checker in `scripts/check-profile.sh` that asserts required strings and section order before push.

**Tech Stack:** Markdown (GitHub profile README), inline SVG, `github-readme-stats` image URLs, `bash` + `grep` for checks, `gh` for remote create/push.

## Global Constraints

- Brand: **Geexy** / handle `Geexy0`
- Aesthetic: event horizon — void `#0B0E14`, navy `#12182A`, thin cyan→violet accent; no cartoon blackhole
- Approach: static cosmic shell + light telemetry only
- Featured: Blazar (Upcoming, no private link), genesis (blurb only — repo private), SDR (link `https://github.com/Geexy0/SDR`)
- Telemetry: transparent/dark stats + top-langs, `hide_rank=true`, one centered row
- Stack labels exactly: `Rust · Python · C/C++ · C# · FastAPI · React`
- Out of scope: visitor counters, typing GIF banners, trophy boards, emoji walls, badge spam
- About copy (verbatim): `Security engineer who builds supervised offensive tooling and RF/OSINT systems. Authorized targets only. Drawn to the same things as astrophysics — signals in the dark, hard constraints, long horizons.`

---

## File map

| File | Responsibility |
|------|----------------|
| `assets/banner.svg` | Hero visual: wordmark, subtitle, accretion motif, starfield |
| `README.md` | Profile sections in order: banner → About → Featured → Telemetry → Stack → Signal |
| `scripts/check-profile.sh` | Asserts required files, colors, copy, section headings, and forbidden patterns |
| `docs/superpowers/specs/2026-12-02-github-profile-design.md` | Spec (already committed; do not rewrite unless requirements change) |

---

### Task 1: Profile checker script

**Files:**
- Create: `scripts/check-profile.sh`
- Test: run `bash scripts/check-profile.sh` (fails until later tasks add assets)

**Interfaces:**
- Consumes: nothing yet
- Produces: executable checker that exits `0` on pass, `1` on fail; prints `OK` or `FAIL: <reason>`

- [ ] **Step 1: Write the checker with all assertions**

Create `scripts/check-profile.sh`:

```bash
#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
fail() { echo "FAIL: $*"; exit 1; }
ok() { echo "OK: $*"; }

BANNER="$ROOT/assets/banner.svg"
README="$ROOT/README.md"

[[ -f "$BANNER" ]] || fail "missing assets/banner.svg"
[[ -f "$README" ]] || fail "missing README.md"

grep -q '#0B0E14' "$BANNER" || fail "banner missing void color #0B0E14"
grep -q '#12182A' "$BANNER" || fail "banner missing navy #12182A"
grep -q '>Geexy<' "$BANNER" || fail "banner missing Geexy wordmark"
grep -q 'cybersecurity · systems · deep space' "$BANNER" || fail "banner missing subtitle"

grep -q 'assets/banner.svg' "$README" || fail "README does not reference banner.svg"
grep -q '## About' "$README" || fail "README missing ## About"
grep -q '## Featured orbit' "$README" || fail "README missing ## Featured orbit"
grep -q '## Telemetry' "$README" || fail "README missing ## Telemetry"
grep -q '## Stack' "$README" || fail "README missing ## Stack"
grep -q '## Signal' "$README" || fail "README missing ## Signal"

grep -q 'Security engineer who builds supervised offensive tooling and RF/OSINT systems. Authorized targets only. Drawn to the same things as astrophysics — signals in the dark, hard constraints, long horizons.' "$README" || fail "README missing approved About copy"

grep -q 'Blazar' "$README" || fail "README missing Blazar"
grep -q 'Upcoming' "$README" || fail "README missing Upcoming badge/label for Blazar"
grep -q 'genesis' "$README" || fail "README missing genesis"
grep -q 'SDR' "$README" || fail "README missing SDR"
grep -q 'https://github.com/Geexy0/SDR' "$README" || fail "README missing public SDR link"

if grep -Eq 'github.com/Geexy0/(Blazar|genesis)' "$README"; then
  fail "README must not link private Blazar/genesis"
fi

grep -q 'github-readme-stats.vercel.app/api?username=Geexy0' "$README" || fail "README missing stats widget"
grep -q 'top-langs' "$README" || fail "README missing top-langs widget"
grep -q 'hide_rank=true' "$README" || fail "README stats must hide_rank=true"

grep -q 'Rust · Python · C/C++ · C# · FastAPI · React' "$README" || fail "README missing exact Stack line"

if grep -qiE '\bvisitor\b|\btrophy\b|typing\.svg|profile-counter' "$README"; then
  fail "forbidden widget pattern present"
fi

# Section order: About before Featured before Telemetry before Stack before Signal
python3 - <<'PY' "$README" || fail "section order incorrect"
import sys
from pathlib import Path
text = Path(sys.argv[1]).read_text()
heads = ["## About", "## Featured orbit", "## Telemetry", "## Stack", "## Signal"]
idxs = []
for h in heads:
    i = text.find(h)
    if i < 0:
        raise SystemExit(1)
    idxs.append(i)
if idxs != sorted(idxs):
    raise SystemExit(1)
print("order ok")
PY

ok "profile checks passed"
```

- [ ] **Step 2: Make executable and run (expect FAIL — missing files)**

```bash
chmod +x scripts/check-profile.sh
bash scripts/check-profile.sh
```

Expected: `FAIL: missing assets/banner.svg` (or missing README)

- [ ] **Step 3: Commit**

```bash
git add scripts/check-profile.sh
git commit -m "test: add profile README/SVG checker"
```

---

### Task 2: Event-horizon banner SVG

**Files:**
- Create: `assets/banner.svg`
- Test: `bash scripts/check-profile.sh` (still fails on README until Task 3)

**Interfaces:**
- Consumes: color tokens and subtitle from Global Constraints
- Produces: `assets/banner.svg` with `#0B0E14`, `#12182A`, wordmark `Geexy`, subtitle `cybersecurity · systems · deep space`

- [ ] **Step 1: Create `assets/banner.svg`**

```svg
<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="360" viewBox="0 0 1200 360" role="img" aria-label="Geexy — cybersecurity · systems · deep space">
  <defs>
    <linearGradient id="void" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="#0B0E14"/>
      <stop offset="100%" stop-color="#12182A"/>
    </linearGradient>
    <radialGradient id="disk" cx="62%" cy="48%" r="38%">
      <stop offset="0%" stop-color="#7DD3FC" stop-opacity="0.55"/>
      <stop offset="35%" stop-color="#A78BFA" stop-opacity="0.35"/>
      <stop offset="70%" stop-color="#12182A" stop-opacity="0.2"/>
      <stop offset="100%" stop-color="#0B0E14" stop-opacity="0"/>
    </radialGradient>
    <radialGradient id="hole" cx="50%" cy="50%" r="50%">
      <stop offset="0%" stop-color="#000000"/>
      <stop offset="70%" stop-color="#0B0E14"/>
      <stop offset="100%" stop-color="#0B0E14" stop-opacity="0"/>
    </radialGradient>
  </defs>

  <rect width="1200" height="360" fill="url(#void)"/>

  <!-- muted starfield -->
  <g fill="#E5E7EB" opacity="0.55">
    <circle cx="80" cy="40" r="1.2"/>
    <circle cx="160" cy="90" r="0.8"/>
    <circle cx="240" cy="30" r="1"/>
    <circle cx="320" cy="120" r="0.7"/>
    <circle cx="420" cy="55" r="1.1"/>
    <circle cx="520" cy="25" r="0.6"/>
    <circle cx="610" cy="100" r="0.9"/>
    <circle cx="700" cy="45" r="1.2"/>
    <circle cx="780" cy="130" r="0.7"/>
    <circle cx="860" cy="35" r="1"/>
    <circle cx="940" cy="80" r="0.8"/>
    <circle cx="1020" cy="50" r="1.1"/>
    <circle cx="1100" cy="110" r="0.7"/>
    <circle cx="1150" cy="70" r="0.9"/>
    <circle cx="200" cy="200" r="0.7"/>
    <circle cx="480" cy="220" r="0.8"/>
    <circle cx="900" cy="210" r="0.6"/>
    <circle cx="1050" cy="250" r="0.9"/>
  </g>

  <!-- accretion / event-horizon motif (right side) -->
  <ellipse cx="900" cy="180" rx="210" ry="78" fill="url(#disk)" transform="rotate(-18 900 180)"/>
  <ellipse cx="900" cy="180" rx="150" ry="42" fill="none" stroke="#7DD3FC" stroke-opacity="0.35" stroke-width="1.5" transform="rotate(-18 900 180)"/>
  <ellipse cx="900" cy="180" rx="110" ry="28" fill="none" stroke="#A78BFA" stroke-opacity="0.4" stroke-width="1.2" transform="rotate(-18 900 180)"/>
  <circle cx="900" cy="180" r="36" fill="url(#hole)"/>
  <circle cx="900" cy="180" r="36" fill="none" stroke="#7DD3FC" stroke-opacity="0.25" stroke-width="2"/>

  <!-- brand -->
  <text x="72" y="168" font-family="ui-sans-serif, system-ui, -apple-system, Segoe UI, sans-serif" font-size="72" font-weight="700" fill="#F9FAFB" letter-spacing="1.5">Geexy</text>
  <text x="76" y="214" font-family="ui-sans-serif, system-ui, -apple-system, Segoe UI, sans-serif" font-size="20" font-weight="500" fill="#9CA3AF" letter-spacing="2.5">cybersecurity · systems · deep space</text>
</svg>
```

Note: the wordmark must appear as the text node content `Geexy` so the checker’s `>Geexy<` match succeeds (it does in the `<text>...</text>` above).

- [ ] **Step 2: Run checker (expect FAIL on missing README)**

```bash
bash scripts/check-profile.sh
```

Expected: `FAIL: missing README.md`

- [ ] **Step 3: Commit**

```bash
git add assets/banner.svg
git commit -m "feat: add event-horizon profile banner SVG"
```

---

### Task 3: Profile README (all sections)

**Files:**
- Create: `README.md`
- Test: `bash scripts/check-profile.sh`

**Interfaces:**
- Consumes: `assets/banner.svg`; stats URLs for `Geexy0`; featured blurbs from Global Constraints
- Produces: complete profile README passing `scripts/check-profile.sh`

- [ ] **Step 1: Create `README.md`**

```markdown
<div align="center">
  <img src="assets/banner.svg" alt="Geexy — cybersecurity · systems · deep space" width="100%" />
</div>

## About

Security engineer who builds supervised offensive tooling and RF/OSINT systems. Authorized targets only. Drawn to the same things as astrophysics — signals in the dark, hard constraints, long horizons.

## Featured orbit

| Project | Status | Notes |
|--------|--------|-------|
| **Blazar** | Upcoming | Supervised pentesting agent — recon → gated exploitation → open attack routes. Public preview coming. |
| **genesis** | Private / brewing | Local OSINT workstation. |
| **[SDR](https://github.com/Geexy0/SDR)** | Public | PortaPack H4M + HackRF cyber-deck — RX-first recon, lab-gated TX. |

## Telemetry

<p align="center">
  <img src="https://github-readme-stats.vercel.app/api?username=Geexy0&show_icons=true&theme=transparent&hide_rank=true&bg_color=00000000&title_color=7DD3FC&icon_color=A78BFA&text_color=E5E7EB&border_color=12182A" alt="Geexy0 GitHub stats" />
  <img src="https://github-readme-stats.vercel.app/api/top-langs/?username=Geexy0&layout=compact&theme=transparent&hide_rank=true&bg_color=00000000&title_color=7DD3FC&text_color=E5E7EB&border_color=12182A" alt="Geexy0 top languages" />
</p>

## Stack

`Rust · Python · C/C++ · C# · FastAPI · React`

## Signal

[github.com/Geexy0](https://github.com/Geexy0)
```

- [ ] **Step 2: Run checker (expect PASS)**

```bash
bash scripts/check-profile.sh
```

Expected: `OK: profile checks passed`

- [ ] **Step 3: Commit**

```bash
git add README.md
git commit -m "feat: add event-horizon GitHub profile README"
```

---

### Task 4: Publish `Geexy0/Geexy0` on GitHub

**Files:**
- Remote only (create public repo, push `main`)
- Verify: `gh repo view Geexy0/Geexy0 --web` / profile page shows README

**Interfaces:**
- Consumes: local `main` with README + assets + checker
- Produces: public `https://github.com/Geexy0/Geexy0` with README rendered on `https://github.com/Geexy0`

- [ ] **Step 1: Re-run checker before publish**

```bash
bash scripts/check-profile.sh
```

Expected: `OK: profile checks passed`

- [ ] **Step 2: Create public repo and push**

```bash
gh repo create Geexy0/Geexy0 --public --source=. --remote=origin --push --description "Geexy profile — cybersecurity · systems · deep space"
```

If the repo already exists empty:

```bash
git remote add origin https://github.com/Geexy0/Geexy0.git
git push -u origin main
```

Expected: push succeeds; `gh repo view Geexy0/Geexy0 --json url -q .url` prints `https://github.com/Geexy0/Geexy0`

- [ ] **Step 3: Verify profile surface**

```bash
gh api repos/Geexy0/Geexy0/readme --jq .name
curl -sI "https://github-readme-stats.vercel.app/api?username=Geexy0&hide_rank=true" | head -n 1
```

Expected: readme name `README.md`; stats endpoint returns `HTTP/2 200` (or `HTTP/1.1 200`)

- [ ] **Step 4: Final commit only if anything changed during publish docs**

No commit required if tree clean. If a note was added:

```bash
git status
```

Expected: `nothing to commit, working tree clean`

---

## Spec coverage checklist

| Spec requirement | Task |
|------------------|------|
| Hero SVG banner with Geexy + subtitle + cosmic motif | Task 2 |
| About approved copy | Task 3 |
| Featured: Blazar Upcoming, genesis no private link, SDR linked | Task 3 (+ checker Task 1) |
| Telemetry one row, hide_rank | Task 3 |
| Stack exact line | Task 3 |
| Signal GitHub link | Task 3 |
| No counters/trophies/typing banners | Task 1 forbidden patterns |
| Create/push `Geexy0/Geexy0` | Task 4 |
| Colors `#0B0E14` / `#12182A` | Task 2 + Task 1 |

## Self-review notes

- No TBD/TODO placeholders in steps
- Checker private-link logic uses an explicit `if grep -Eq` block (avoid `grep && fail \|\| true` ambiguity)
- At plan time: Blazar and genesis are **private**; SDR is **public** — README must not link the private repos

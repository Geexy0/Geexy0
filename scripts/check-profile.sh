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
grep -q 'cybersecurity · systems' "$BANNER" || fail "banner missing subtitle"
if grep -q 'deep space' "$BANNER"; then
  fail "banner still contains deep space"
fi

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

grep -q 'assets/stats.svg' "$README" || fail "README missing committed stats.svg"
grep -q 'assets/top-langs.svg' "$README" || fail "README missing committed top-langs.svg"
[[ -f "$ROOT/assets/stats.svg" ]] || fail "missing assets/stats.svg"
[[ -f "$ROOT/assets/top-langs.svg" ]] || fail "missing assets/top-langs.svg"
if grep -Eq 'github-readme-stats|vercel\.app/api' "$README"; then
  fail "README must not use flaky remote stats hosts"
fi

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

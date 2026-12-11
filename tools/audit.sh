#!/usr/bin/env bash
# Mechanical audit of ArgLean:
# - Zero `sorry`, zero `native_decide`, zero custom `axiom`, zero `@[extern`
# - `@[implemented_by]` restricted strictly to ArgLean/Kernel/Cite.lean and ArgLean/Lang/Lint.lean
# - Every ArgLean/Const/*.lean (once generated) proves `_ok` and `_accounted` via `decide +kernel`
# - Audit.lean (once added) verifies all headline theorems depend only on Lean's standard axioms
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

TARGETS=(ArgLean ArgLean.lean)
[ -f Audit.lean ] && TARGETS+=(Audit.lean)

fail=0
check_absent() {
  local label="$1"
  local pattern="$2"
  if grep -rnE "$pattern" "${TARGETS[@]}" 2>/dev/null; then
    echo "FAIL: forbidden $label found!"
    fail=1
  else
    echo "OK: zero $label"
  fi
}

check_absent "sorry" '\bsorry\b'
check_absent "native_decide" '\bnative_decide\b'
check_absent "custom axiom" '^[[:space:]]*axiom\b'
check_absent "@[extern" '@\[extern'

# Check @[implemented_by] whitelist
bad_impl=$(grep -rn '@\[implemented_by' "${TARGETS[@]}" 2>/dev/null \
  | grep -v '^ArgLean/Kernel/Cite.lean:' \
  | grep -v '^ArgLean/Lang/Lint.lean:' || true)
if [ -n "$bad_impl" ]; then
  echo "FAIL: unexpected @[implemented_by]:"
  echo "$bad_impl"
  fail=1
else
  echo "OK: @[implemented_by] restricted to Cite.lean and Lint.lean"
fi

# Check every generated Const module has _ok and _accounted by decide +kernel
shopt -s nullglob
const_files=(ArgLean/Const/*.lean)
if [ "${#const_files[@]}" -gt 0 ]; then
  for f in "${const_files[@]}"; do
    if ! grep -q '_ok : .* = true := by decide +kernel' "$f"; then
      echo "FAIL: missing kernel _ok proof in $f"
      fail=1
    fi
    if ! grep -q '_accounted : .* = true := by decide +kernel' "$f"; then
      echo "FAIL: missing kernel _accounted proof in $f"
      fail=1
    fi
  done
  echo "OK: all ${#const_files[@]} Const modules prove _ok and _accounted via decide +kernel"
else
  echo "INFO: no ArgLean/Const/*.lean modules yet (skipping _ok/_accounted check)"
fi

if [ -f Audit.lean ]; then
  echo "Running lake env lean Audit.lean..."
  out=$(lake env lean Audit.lean 2>&1)
  echo "$out"
  if echo "$out" | grep -E 'depends on axioms:' | grep -vE 'propext|Classical\.choice|Quot\.sound|does not depend on any axioms'; then
    echo "FAIL: non-standard axiom detected in Audit.lean!"
    fail=1
  else
    echo "OK: all audited theorems use only Lean standard axioms"
  fi
fi

exit "$fail"

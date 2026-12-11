#!/usr/bin/env bash
# Mechanical audit of ArgLean:
# - Zero `sorry`, zero `native_decide`, zero custom `axiom`, zero `@[extern`
# - `@[implemented_by]` restricted strictly to ArgLean/Kernel/Cite.lean and ArgLean/Lang/Lint.lean
# - Audit.lean verifies theorems in the ArgLean namespace depend only on Lean's standard axioms
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

TARGETS=(ArgLean ArgLean.lean Audit.lean)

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

check_absent "sorry" '(^|[^[:alnum:]_])sorry([^[:alnum:]_]|$)'
check_absent "native_decide" '(^|[^[:alnum:]_])native_decide([^[:alnum:]_]|$)'
check_absent "custom axiom" '^[[:space:]]*axiom[[:space:]]'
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

# Audit.lean checks each axiom separately, including mixed dependency sets.
lake env lean Audit.lean
exit "$fail"

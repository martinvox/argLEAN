// Same cross-products as ArgLean.Findings.firstRound. No floating-point percentages.
export function firstRound(leader, second, total) {
  const [a, b, n] = [leader, second, total].map(BigInt);
  if (n <= 0n || b < 0n || a < b || a + b > n || (b === 0n && a !== n)) {
    return null;
  }
  return 100n * a > 45n * n || (100n * a >= 40n * n && 100n * a > 100n * b + 10n * n);
}

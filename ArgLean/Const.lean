import ArgLean.Const.PrimeraParteCapI
import ArgLean.Const.PrimeraParteCapII
import ArgLean.Const.SegundaParteLegislativo
import ArgLean.Const.SegundaParteEjecutivo
import ArgLean.Const.SegundaParteJudicial
import ArgLean.Const.Transitorias

namespace ArgLean

/-- All 148 provisions of the Constitución de la Nación Argentina (1853–1994). -/
def constitution : List Article :=
  primeraParteCapI ++ primeraParteCapII ++ segundaParteLegislativo ++ segundaParteEjecutivo ++ segundaParteJudicial ++ transitorias

/-- Every provision replays byte-for-byte from 1853 to 1994 inside Lean's kernel. -/
theorem all_ok : constitution.all Article.ok = true := by
  simp only [constitution, primeraParteCapI, primeraParteCapII, segundaParteLegislativo, segundaParteEjecutivo, segundaParteJudicial, transitorias, List.cons_append, List.nil_append, List.all_cons, List.all_nil, Bool.and_true,
    preambulo_ok, a1_ok, a2_ok, a3_ok, a4_ok, a5_ok, a6_ok, a7_ok, a8_ok, a9_ok, a10_ok, a11_ok, a12_ok, a13_ok, a14_ok, a14_bis_ok, a15_ok, a16_ok, a17_ok, a18_ok, a19_ok, a20_ok, a21_ok, a22_ok, a23_ok, a24_ok, a25_ok, a26_ok, a27_ok, a28_ok, a29_ok, a30_ok, a31_ok, a32_ok, a33_ok, a34_ok, a35_ok, a36_ok, a37_ok, a38_ok, a39_ok, a40_ok, a41_ok, a42_ok, a43_ok, a44_ok, a45_ok, a46_ok, a47_ok, a48_ok, a49_ok, a50_ok, a51_ok, a52_ok, a53_ok, a54_ok, a55_ok, a56_ok, a57_ok, a58_ok, a59_ok, a60_ok, a61_ok, a62_ok, a63_ok, a64_ok, a65_ok, a66_ok, a67_ok, a68_ok, a69_ok, a70_ok, a71_ok, a72_ok, a73_ok, a74_ok, a75_ok, a76_ok, a77_ok, a78_ok, a79_ok, a80_ok, a81_ok, a82_ok, a83_ok, a84_ok, a85_ok, a86_ok, a87_ok, a88_ok, a89_ok, a90_ok, a91_ok, a92_ok, a93_ok, a94_ok, a95_ok, a96_ok, a97_ok, a98_ok, a99_ok, a100_ok, a101_ok, a102_ok, a103_ok, a104_ok, a105_ok, a106_ok, a107_ok, a108_ok, a109_ok, a110_ok, a111_ok, a112_ok, a113_ok, a114_ok, a115_ok, a116_ok, a117_ok, a118_ok, a119_ok, a120_ok, a121_ok, a122_ok, a123_ok, a124_ok, a125_ok, a126_ok, a127_ok, a128_ok, a129_ok, t1_ok, t2_ok, t3_ok, t4_ok, t5_ok, t6_ok, t7_ok, t8_ok, t9_ok, t10_ok, t11_ok, t12_ok, t13_ok, t14_ok, t15_ok, t16_ok, t17_ok]

/-- Every byte of today's 1994 text is traced back to 1853 or an exact reform edit. -/
theorem all_accounted : constitution.all Article.accounted = true := by
  simp only [constitution, primeraParteCapI, primeraParteCapII, segundaParteLegislativo, segundaParteEjecutivo, segundaParteJudicial, transitorias, List.cons_append, List.nil_append, List.all_cons, List.all_nil, Bool.and_true,
    preambulo_accounted, a1_accounted, a2_accounted, a3_accounted, a4_accounted, a5_accounted, a6_accounted, a7_accounted, a8_accounted, a9_accounted, a10_accounted, a11_accounted, a12_accounted, a13_accounted, a14_accounted, a14_bis_accounted, a15_accounted, a16_accounted, a17_accounted, a18_accounted, a19_accounted, a20_accounted, a21_accounted, a22_accounted, a23_accounted, a24_accounted, a25_accounted, a26_accounted, a27_accounted, a28_accounted, a29_accounted, a30_accounted, a31_accounted, a32_accounted, a33_accounted, a34_accounted, a35_accounted, a36_accounted, a37_accounted, a38_accounted, a39_accounted, a40_accounted, a41_accounted, a42_accounted, a43_accounted, a44_accounted, a45_accounted, a46_accounted, a47_accounted, a48_accounted, a49_accounted, a50_accounted, a51_accounted, a52_accounted, a53_accounted, a54_accounted, a55_accounted, a56_accounted, a57_accounted, a58_accounted, a59_accounted, a60_accounted, a61_accounted, a62_accounted, a63_accounted, a64_accounted, a65_accounted, a66_accounted, a67_accounted, a68_accounted, a69_accounted, a70_accounted, a71_accounted, a72_accounted, a73_accounted, a74_accounted, a75_accounted, a76_accounted, a77_accounted, a78_accounted, a79_accounted, a80_accounted, a81_accounted, a82_accounted, a83_accounted, a84_accounted, a85_accounted, a86_accounted, a87_accounted, a88_accounted, a89_accounted, a90_accounted, a91_accounted, a92_accounted, a93_accounted, a94_accounted, a95_accounted, a96_accounted, a97_accounted, a98_accounted, a99_accounted, a100_accounted, a101_accounted, a102_accounted, a103_accounted, a104_accounted, a105_accounted, a106_accounted, a107_accounted, a108_accounted, a109_accounted, a110_accounted, a111_accounted, a112_accounted, a113_accounted, a114_accounted, a115_accounted, a116_accounted, a117_accounted, a118_accounted, a119_accounted, a120_accounted, a121_accounted, a122_accounted, a123_accounted, a124_accounted, a125_accounted, a126_accounted, a127_accounted, a128_accounted, a129_accounted, t1_accounted, t2_accounted, t3_accounted, t4_accounted, t5_accounted, t6_accounted, t7_accounted, t8_accounted, t9_accounted, t10_accounted, t11_accounted, t12_accounted, t13_accounted, t14_accounted, t15_accounted, t16_accounted, t17_accounted]

end ArgLean

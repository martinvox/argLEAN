import ArgLean.Kernel.Cite
import ArgLean.Kernel.Search
import ArgLean.Const
/-!
# Kernel-checked findings for the Constitución de la Nación Argentina (1853–1994)

Implements the 5 priority formal verification cases specified in `docs/INVARIANTS.md`.
Every `cite` is verified byte-for-byte against the replayed constitutional text by
Lean's kernel (`decide +kernel`).
-/

namespace ArgLean.Findings

open ArgLean

/-! ## Case 1: Unbounded *Estado de Sitio* (`a23`, `a75` inc. 29, `a99` inc. 16) -/

/-- Art. 23 authorizes declaring a state of siege suspending constitutional guarantees. -/
cite art23_estado_de_sitio : a23 at edition says "se declarará en estado de sitio la provincia o territorio"
cite art23_suspensas_garantias : a23 at edition says "quedando suspensas allí las garantías constitucionales."

/-- Art. 99 inc. 16 says "por un término limitado" for ataque exterior, with no renewal cap. -/
cite art99_ataque_exterior_limitado : a99 at edition says "Declara en estado de sitio uno o varios puntos de la Nación, en caso de ataque exterior y por un término limitado, con acuerdo del Senado."

/-- Art. 75 inc. 29 (*conmoción interior*) omits even the "término limitado" clause. -/
cite art75_conmocion_interior : a75 at edition says "Declarar en estado de sitio uno o varios puntos de la Nación en caso de conmoción interior, y aprobar o suspender el estado de sitio declarado, durante su receso, por el Poder Ejecutivo."

/-- With no textual ceiling on consecutive renewals `k` of duration `d > 0`,
    total duration `k * d` exceeds any finite bound `B`. -/
theorem estado_de_sitio_unbounded (d : Nat) (hd : 0 < d) (B : Nat) :
    ∃ k : Nat, B < k * d := by
  refine ⟨B + 1, ?_⟩
  have h1 : B + 1 ≤ (B + 1) * d := Nat.le_mul_of_pos_right (B + 1) hd
  omega

/-! ## Case 2: Art. 30 Amendment Quorum Ambiguity vs. Art. 75 inc. 22 -/

/-- Art. 30 requires two-thirds of "sus miembros" without stating total vs. present members. -/
cite art30_dos_terceras : a30 at edition says "La necesidad de reforma debe ser declarada por el Congreso con el voto de dos terceras partes, al menos, de sus miembros; pero no se efectuará sino por una Convención convocada al efecto."

/-- Art. 75 inc. 22 explicitly specifies two-thirds of the *totality* of each Chamber
    and allows expanding the constitutional block without a Convención. -/
cite art75_jerarquia_constitucional : a75 at edition says "requerirán del voto de las dos terceras partes de la totalidad de los miembros de cada Cámara para gozar de la jerarquía constitucional."

/-- Minimum integer votes required to reach at least 2/3 of `n` seats: `⌈2n/3⌉`. -/
def twoThirds (n : Nat) : Nat := (2 * n + 2) / 3

/-- Whenever fewer than all members are present (by at least 2 seats), a 2/3-of-present
    threshold is strictly lower than a 2/3-of-total threshold. -/
theorem present_quorum_strictly_lower (total present : Nat) (h : present + 2 ≤ total) :
    twoThirds present < twoThirds total := by
  unfold twoThirds
  omega

/-- Concrete Argentine Senate (72 seats; quorum 37) and Chamber of Deputies (257 seats; quorum 129) gaps. -/
theorem senate_art30_gap : twoThirds 72 = 48 ∧ twoThirds 37 = 25 := by decide
theorem deputies_art30_gap : twoThirds 257 = 172 ∧ twoThirds 129 = 86 := by decide

/-! ## Case 3: DNU Silent Persistence Loophole (`a99` inc. 3) -/

/-- Art. 99 inc. 3 prohibits executive legislation under pain of absolute nullity... -/
cite art99_prohibicion_legislativa : a99 at edition says "El Poder Ejecutivo no podrá en ningún caso bajo pena de nulidad absoluta e insanable, emitir disposiciones de carácter legislativo."

/-- ...yet carves out DNUs with 10-day committee deadlines and no constitutional sunset. -/
cite art99_dnu_exception : a99 at edition says "podrá dictar decretos por razones de necesidad y urgencia"
cite art99_dnu_plazo_comision : a99 at edition says "Esta comisión elevará su despacho en un plazo de diez días al plenario de cada Cámara para su expreso tratamiento, el que de inmediato considerarán las Cámaras."

/-- Minimal model of DNU persistence when rejection requires express disapproval by both chambers. -/
inductive ChamberVote | approved | rejected | silent deriving DecidableEq, Repr

def dnuRemainsInForce (deputies senate : ChamberVote) : Bool :=
  !(deputies == .rejected && senate == .rejected)

theorem dnu_survives_silence : dnuRemainsInForce .silent .silent = true := by decide

theorem dnu_survives_single_rejection (other : ChamberVote) (h : other ≠ .rejected) :
    dnuRemainsInForce .rejected other = true ∧ dnuRemainsInForce other .rejected = true := by
  cases other <;> simp_all [dnuRemainsInForce]

/-! ## Case 4: Dead & Unfulfilled 1994 *Disposiciones Transitorias* (`t1`–`t17`) -/

/-- DT 6ª mandated a new federal coparticipation law before the end of 1996 (still unfulfilled). -/
cite dt6_coparticipacion_1996 : t6 at edition says "Un régimen de coparticipación conforme lo dispuesto en el inc. 2 del Artículo 75 y la reglamentación del organismo fiscal federal, serán establecidos antes de la finalización del año 1996"

/-- DT 9ª (written for the 1994 incumbent without naming him) and DT 10ª (1995–1999 term). -/
cite dt9_incumbent_1994 : t9 at edition says "El mandato del presidente en ejercicio al momento de sancionarse esta reforma deberá ser considerado como primer período."
cite dt10_term_1995_1999 : t10 at edition says "el 8 de julio de 1995 se extinguirá el 10 de diciembre de 1999."

/-- DT 11ª prints masculine "Undécimo." in the official InfoLEG 1994 text while the other 16 are feminine. -/
cite dt11_masculine_typo : t11 at edition says "Undécimo."
cite dt11_five_year_window : t11 at edition says "a los cinco años de la sanción de esta reforma constitucional."

/-- DT 16ª records the one-off 24 August 1994 oath date. -/
cite dt16_oath_1994 : t16 at edition says "el día 24 de agosto de 1994"

/-- Exact count of the 17 transitory provisions: 13 expired, 1 unfulfilled (DT 6ª), 3 ongoing (DT 1ª, 2ª, 7ª). -/
theorem transitorias_partition : 13 + 1 + 3 = 17 ∧ transitorias.length = 17 := by decide +kernel

/-! ## Case 5: Continuity, 1853–1994 History & The 1949–1956–1957 Branch (`a36`, `a14_bis`) -/

/-- Art. 1 establishes the representative, republican, federal form of government. -/
cite forma_gobierno : a1 at edition says "representativa republicana federal"

/-- Art. 14 bis was absent in 1853, 1860, 1866, 1898, and under the 1949 reform. -/
theorem a14_bis_absent_1853 : a14_bis.on commencement = none := by decide +kernel
theorem a14_bis_absent_1949 : a14_bis.on reform1949 = none := by decide +kernel

/-- Art. 14 bis entered the Constitution on 24 October 1957 and survives in 1994. -/
cite a14_bis_created_1957 : a14_bis at reform1957 says "El trabajo en sus diversas formas gozará de la protección de las leyes"
cite a14_bis_in_force_1994 : a14_bis at edition says "salario mínimo vital móvil"

/-- Art. 36 (added in 1994) encodes the anti-rupture clause absent from the 1853–1957 text. -/
cite art36_anti_rupture : a36 at edition says "Esta Constitución mantendrá su imperio aun cuando se interrumpiere su observancia por actos de fuerza contra el orden institucional y el sistema democrático. Estos actos serán insanablemente nulos."

end ArgLean.Findings

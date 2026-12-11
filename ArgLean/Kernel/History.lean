import ArgLean.Kernel.Text
/-!
# Articles, constitutional reforms, and the passage of time

Each provision of the Argentine Constitution (*Constitución de la Nación
Argentina*) is stored as its original 1853 text (`1853-05-01`, if it existed
then), a chronological list of dated edits across constitutional conventions
and proclamations (`1860`, `1866`, `1898`, `1949`, `1956` repeal, `1957`,
`1994`), and its normalized InfoLEG text (Ley 24.430, `1994-08-22`, or
`none` if derogated).

`Article.ok` replays every edit in Lean's kernel and verifies that the sequence
leads byte-for-byte from the 1853 text to the normalized final text.

Days are `yyyymmdd` natural numbers (`18530501` .. `19940822`).
-/

namespace ArgLean

abbrev Day := Nat

/-- 1 May 1853: sanction of the original Constitución de la Confederación Argentina. -/
def commencement : Day := 18530501
/-- 25 September 1860: 1860 Constitutional Convention reform. -/
def reform1860 : Day := 18600925
/-- 12 September 1866: 1866 Constitutional Convention reform. -/
def reform1866 : Day := 18660912
/-- 15 March 1898: 1898 Constitutional Convention reform. -/
def reform1898 : Day := 18980315
/-- 11 March 1949: 1949 Constitutional Convention reform (later repealed in 1956). -/
def reform1949 : Day := 19490311
/-- 27 April 1956: Proclama repealing the 1949 reform and restoring the 1853–1898 text. -/
def repeal1956 : Day := 19560427
/-- 24 October 1957: 1957 Constitutional Convention reform (added Art. 14 bis). -/
def reform1957 : Day := 19571024
/-- 22 August 1994: 1994 Constitutional Convention reform (texto ordenado Ley 24.430). -/
def edition : Day := 19940822

/-- Legal instrument that enacted a textual change. -/
inductive Source where
  /-- Convención Nacional Constituyente of `year` (1860, 1866, 1898, 1949, 1957, 1994) -/
  | convencion (year : Nat)
  /-- Ley del Congreso de la Nación N° `num` (e.g. Ley 24.430 texto ordenado) -/
  | ley (num : Nat)
  /-- Proclama / acto de facto (e.g. Proclama del 27 de abril de 1956) -/
  | proclama (year : Nat)
  /-- Named instrument or proposed bill -/
  | instrument (name : String)
  /-- Editorial departure not tied to a modifying norm -/
  | print
  deriving Repr, DecidableEq

inductive Op where
  | create (new : Text)
  | splice (pos : Nat) (old new : Text)
  | omit
  deriving Repr, DecidableEq

structure Edit where
  source : Source
  sec : String
  day : Day
  op : Op
  deriving Repr

/-- Apply one edit. Outer `none` means the edit does not fit the text at that step. -/
def Op.run : Op → Option Text → Option (Option Text)
  | .create new, none => bif Nat.blt new.code (256 ^ new.len) then some (some new) else none
  | .splice i old new, some t =>
    bif t.has i old && Nat.blt new.code (256 ^ new.len) then some (some (t.splice i old.len new)) else none
  | .omit, some _ => some none
  | _, _ => none

/-- An accepted splice replaces `old` by `new` at byte offset `i` and touches nothing else. -/
theorem Op.run_splice {i : Nat} {old new t u : Text} (h : (Op.splice i old new).run (some t) = some (some u)) :
    (t.bytes.drop i).take old.len = old.bytes ∧
    u.bytes = t.bytes.take i ++ new.bytes ++ t.bytes.drop (i + old.len) := by
  cases hb : (t.has i old && Nat.blt new.code (256 ^ new.len)) with
  | false => simp [Op.run, hb] at h
  | true =>
    simp only [Op.run, hb, Bool.cond_true, Option.some.injEq] at h
    rw [Bool.and_eq_true] at hb
    subst h
    refine ⟨Text.has_sound hb.1, Text.splice_bytes ?_ (Nat.le_of_ble_eq_true hb.2)⟩
    have h1 := hb.1
    simp only [Text.has, Bool.and_eq_true] at h1
    exact Nat.le_of_ble_eq_true h1.1

structure Article where
  id : String
  title : String
  chapter : String
  adopted : Option Text
  edits : List Edit
  today : Option Text

/-- Replay edits in non-decreasing date order. -/
def replay : List Edit → Day → Option Text → Option (Option Text)
  | [], _, t => some t
  | e :: es, d, t =>
    bif Nat.ble d e.day then
      (match e.op.run t with | some u => replay es e.day u | none => none)
    else none

def sameText : Option Text → Option Text → Bool
  | none, none => true
  | some a, some b => Nat.beq a.len b.len && Nat.beq a.code b.code
  | _, _ => false

theorem sameText_eq {a b : Option Text} (h : sameText a b = true) : a = b := by
  cases a <;> cases b <;> simp_all [sameText]
  rename_i a b
  cases a; cases b
  simp_all

namespace Article

/-- 1853 text + every dated edit = normalized 1994 InfoLEG text (Ley 24.430). -/
def ok (a : Article) : Bool :=
  match replay a.edits 0 a.adopted with
  | some t => sameText t a.today
  | none => false

theorem ok_sound {a : Article} (h : a.ok = true) : replay a.edits 0 a.adopted = some a.today := by
  unfold ok at h
  split at h
  · rename_i t ht; rw [ht, sameText_eq h]
  · cases h

/-- Edits in force by the end of day `d`. -/
def upTo (a : Article) (d : Day) : List Edit :=
  a.edits.filter (fun e => Nat.ble e.day d)

/-- The words of the article on day `d`, or `none` if it did not exist on that day. -/
def on (a : Article) (d : Day) : Option Text :=
  (replay (a.upTo d) 0 a.adopted).getD none

/-- All eight checkpoint results. 'some none' is absence. 'none' is replay failure. -/
def snapshots (a : Article) : List (Option (Option Text)) :=
  [commencement, reform1860, reform1866, reform1898, reform1949, repeal1956, reform1957, edition].map
    (fun d => replay (a.upTo d) 0 a.adopted)

/-- After the final edit, the article reads as it does today. -/
theorem on_of_settled {a : Article} {d : Day} (h : a.ok = true) (hd : ∀ e ∈ a.edits, e.day ≤ d) :
    a.on d = a.today := by
  have : a.upTo d = a.edits := by
    unfold upTo
    rw [List.filter_eq_self]
    intro e he
    exact Nat.ble_eq_true_of_le (hd e he)
  unfold on
  rw [this, ok_sound h]; rfl

/-- Before the first edit, the article reads as originally adopted. -/
theorem on_of_untouched {a : Article} {d : Day} (hd : ∀ e ∈ a.edits, d < e.day) :
    a.on d = a.adopted := by
  have : a.upTo d = [] := by
    unfold upTo
    rw [List.filter_eq_nil_iff]
    intro e he hb
    exact absurd (Nat.le_of_ble_eq_true hb) (Nat.not_le_of_lt (hd e he))
  unfold on
  rw [this]; rfl

/-- Amended at least once, yet today word-for-word identical to 1853. -/
def thereAndBack (a : Article) : Bool :=
  !a.edits.isEmpty && sameText a.adopted a.today && a.adopted.isSome

end Article

/-! ## Provenance (`blame`)

Follows every byte of today's text back to its origin: source `0` is the 1853
original text, source `k + 1` is the `k`-th edit. -/

structure Run where
  src : Nat
  pos : Nat
  len : Nat
  deriving Repr, DecidableEq

def takeRuns : Nat → List Run → List Run
  | 0, _ => []
  | _, [] => []
  | n, r :: rs => bif Nat.ble r.len n then r :: takeRuns (n - r.len) rs else [⟨r.src, r.pos, n⟩]

def dropRuns : Nat → List Run → List Run
  | 0, rs => rs
  | _, [] => []
  | n, r :: rs => bif Nat.ble r.len n then dropRuns (n - r.len) rs else ⟨r.src, r.pos + n, r.len - n⟩ :: rs

def blameGo : List Edit → Nat → List Run → List Run
  | [], _, rs => rs
  | e :: es, k, rs =>
    match e.op with
    | .create new => blameGo es (k + 1) [⟨k, 0, new.len⟩]
    | .splice i old new =>
      blameGo es (k + 1)
        (takeRuns i rs ++ (bif Nat.beq new.len 0 then [] else [⟨k, 0, new.len⟩]) ++ dropRuns (i + old.len) rs)
    | .omit => blameGo es (k + 1) []

def Article.blame (a : Article) : List Run :=
  blameGo a.edits 1 (match a.adopted with | some t => [⟨0, 0, t.len⟩] | none => [])

def Edit.new (e : Edit) : Text :=
  match e.op with | .create t => t | .splice _ _ t => t | .omit => Text.empty

def nthNew : List Edit → Nat → Text
  | [], _ => Text.empty
  | e :: _, 0 => e.new
  | _ :: es, k + 1 => nthNew es k

def Article.fetch (a : Article) (r : Run) : Text :=
  match r.src with
  | 0 => (a.adopted.getD Text.empty).slice r.pos r.len
  | k + 1 => (nthNew a.edits k).slice r.pos r.len

def glue : List Text → Text
  | [] => Text.empty
  | t :: ts => let r := glue ts; ⟨t.len + r.len, t.code + 256 ^ t.len * r.code⟩

/-- Every byte of today's article is traced back to 1853 or an exact reform edit. -/
def Article.accounted (a : Article) : Bool :=
  sameText (some (glue (a.blame.map a.fetch))) (some (a.today.getD Text.empty))

/-- Fold ASCII uppercase to lowercase and keep alphanumerics, parens, and UTF-8 non-ASCII bytes. -/
def foldByte (b : Nat) : Nat :=
  bif Nat.ble 97 b && Nat.ble b 122 then b
  else bif Nat.ble 65 b && Nat.ble b 90 then b + 32
  else bif Nat.ble 48 b && Nat.ble b 57 then b
  else bif Nat.beq b 40 || Nat.beq b 41 then b
  else bif Nat.ble 128 b then b else 0

def foldGo : Nat → Nat → Nat → Nat → Nat → Text
  | 0, _, n, _, acc => ⟨n, acc⟩
  | k + 1, c, n, p, acc =>
    bif Nat.beq (foldByte (c % 256)) 0 then foldGo k (c / 256) n p acc
    else foldGo k (c / 256) (n + 1) (p * 256) (acc + p * foldByte (c % 256))

def Text.fold (t : Text) : Text := foldGo t.len t.code 0 1 0

end ArgLean

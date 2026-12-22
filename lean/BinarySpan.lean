import Std

/- AX-0002: candidate binary-span separation theorem.
   Vectors are functions from any coordinate type to Bool. The generating
   family is finite, while the coordinate type need not be finite.
   No graph-specific assumptions or external linear-algebra library. -/
namespace AgentX.CycleDoubleCover

universe u

def binaryXor : Bool → Bool → Bool
  | false, b => b
  | true, false => true
  | true, true => false

theorem binaryXorRightFalse (a : Bool) : binaryXor a false = a := by
  cases a <;> rfl

theorem binaryXorInterchange (a b c d : Bool) :
    binaryXor (binaryXor a b) (binaryXor c d) =
      binaryXor (binaryXor a c) (binaryXor b d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

abbrev BinaryVector (α : Type u) := α → Bool

def binaryZero {α : Type u} : BinaryVector α := fun _ => false

def binaryAdd {α : Type u} (x y : BinaryVector α) : BinaryVector α :=
  fun i => binaryXor (x i) (y i)

structure BinaryFunctional (α : Type u) where
  eval : BinaryVector α → Bool
  zero : eval binaryZero = false
  add : ∀ x y, eval (binaryAdd x y) = binaryXor (eval x) (eval y)

def binaryCoordinate {α : Type u} (i : α) : BinaryFunctional α where
  eval := fun x => x i
  zero := rfl
  add := by intro x y; rfl

def binaryFunctionalAdd {α : Type u} (f q : BinaryFunctional α) : BinaryFunctional α where
  eval := fun x => binaryXor (f.eval x) (q.eval x)
  zero := by
    change binaryXor (f.eval binaryZero) (q.eval binaryZero) = false
    simp [f.zero, q.zero, binaryXor]
  add := by
    intro x y
    change binaryXor (f.eval (binaryAdd x y)) (q.eval (binaryAdd x y)) =
      binaryXor (binaryXor (f.eval x) (q.eval x)) (binaryXor (f.eval y) (q.eval y))
    rw [f.add, q.add]
    exact binaryXorInterchange _ _ _ _

/- Recursion over generators. Taking a generator is equivalent to
   subtracting it from the target, since subtraction is XOR. -/
def binarySpan {α : Type u} : List (BinaryVector α) → BinaryVector α → Prop
  | [], d => d = binaryZero
  | g :: gs, d => binarySpan gs d ∨ binarySpan gs (binaryAdd d g)

theorem binarySpanSound {α : Type u} (f : BinaryFunctional α) :
    ∀ gs : List (BinaryVector α), (∀ g ∈ gs, f.eval g = false) →
      ∀ d, binarySpan gs d → f.eval d = false := by
  intro gs
  induction gs with
  | nil =>
    intro hf d hd
    change d = binaryZero at hd
    rw [hd]
    exact f.zero
  | cons g gs ih =>
    intro hf d hd
    have hg := hf g (by simp)
    have ht : ∀ k ∈ gs, f.eval k = false := by
      intro k hk
      exact hf k (List.mem_cons.mpr (Or.inr hk))
    change binarySpan gs d ∨ binarySpan gs (binaryAdd d g) at hd
    rcases hd with h1 | h2
    · exact ih ht d h1
    · have hs := ih ht (binaryAdd d g) h2
      have ha := f.add d g
      rw [hs, hg] at ha
      simpa [binaryXorRightFalse] using ha.symm

/- Separation without choosing a basis. If d lies outside the span with
   the extra generator g, then both d and d+g lie outside the old span.
   Old separators for these two targets can be combined to kill g. -/
theorem binarySpanSeparation {α : Type u} :
    ∀ gs : List (BinaryVector α), ∀ d, ¬ binarySpan gs d →
      ∃ f : BinaryFunctional α, (∀ g ∈ gs, f.eval g = false) ∧ f.eval d = true := by
  classical
  intro gs
  induction gs with
  | nil =>
    intro d hn
    by_cases he : ∃ i : α, d i = true
    · obtain ⟨i, hi⟩ := he
      exact ⟨binaryCoordinate i, by simp, hi⟩
    · exfalso
      apply hn
      change d = binaryZero
      funext i
      change d i = false
      cases hi : d i with
      | false => rfl
      | true => exact False.elim (he ⟨i, hi⟩)
  | cons g gs ih =>
    intro d hn
    have hd : ¬ binarySpan gs d := fun h => hn (Or.inl h)
    have hsum : ¬ binarySpan gs (binaryAdd d g) := fun h => hn (Or.inr h)
    obtain ⟨f, hf, hfd⟩ := ih d hd
    cases hfg : f.eval g with
    | false =>
      refine ⟨f, ?_, hfd⟩
      intro k hk
      rcases List.mem_cons.mp hk with hk | hk
      · simpa [hk] using hfg
      · exact hf k hk
    | true =>
      obtain ⟨q, hq, hqs⟩ := ih (binaryAdd d g) hsum
      have ha := q.add d g
      cases hqg : q.eval g with
      | false =>
        rw [hqs, hqg] at ha
        have hqd : q.eval d = true := by
          simpa [binaryXorRightFalse] using ha.symm
        refine ⟨q, ?_, hqd⟩
        intro k hk
        rcases List.mem_cons.mp hk with hk | hk
        · simpa [hk] using hqg
        · exact hq k hk
      | true =>
        rw [hqs, hqg] at ha
        have hqd : q.eval d = false := by
          cases hdq : q.eval d with
          | false => rfl
          | true => simp [hdq, binaryXor] at ha
        refine ⟨binaryFunctionalAdd f q, ?_, ?_⟩
        · intro k hk
          rcases List.mem_cons.mp hk with hk | hk
          · subst k
            change binaryXor (f.eval g) (q.eval g) = false
            simp [hfg, hqg, binaryXor]
          · change binaryXor (f.eval k) (q.eval k) = false
            simp [hf k hk, hq k hk, binaryXor]
        · change binaryXor (f.eval d) (q.eval d) = true
          simp [hfd, hqd, binaryXor]

theorem binarySpanAnnihilatorCriterion {α : Type u} (gs : List (BinaryVector α))
    (d : BinaryVector α) :
    binarySpan gs d ↔
      ∀ f : BinaryFunctional α, (∀ g ∈ gs, f.eval g = false) → f.eval d = false := by
  classical
  constructor
  · intro hd f hf
    exact binarySpanSound f gs hf d hd
  · intro h
    by_cases hd : binarySpan gs d
    · exact hd
    · exfalso
      obtain ⟨f, hf, hfd⟩ := binarySpanSeparation gs d hd
      have hz := h f hf
      simp [hz] at hfd

#print axioms binaryXorRightFalse
#print axioms binaryXorInterchange
#print axioms binarySpanSound
#print axioms binarySpanSeparation
#print axioms binarySpanAnnihilatorCriterion

end AgentX.CycleDoubleCover

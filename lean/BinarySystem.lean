import BinarySpan

/- AX-0002: candidate explicit coefficient witnesses for finite binary
   linear systems. Each column has one Boolean coefficient. Coordinates
   can be arbitrary; no finite graph assumptions are used here. -/
namespace AgentX.CycleDoubleCover

universe u

theorem binaryXorCancel (a b : Bool) :
    binaryXor (binaryXor a b) b = a := by
  cases a <;> cases b <;> rfl

theorem binaryAddCancel {α : Type u} (x g : BinaryVector α) :
    binaryAdd (binaryAdd x g) g = x := by
  funext i
  exact binaryXorCancel (x i) (g i)

/- Column sum. Length equality in the solution statement disallows
   truncated or excess coefficient lists. -/
def binaryCombination {α : Type u} :
    List (BinaryVector α) → List Bool → BinaryVector α
  | [], _ => binaryZero
  | _ :: _, [] => binaryZero
  | g :: gs, b :: bs =>
    if b then binaryAdd (binaryCombination gs bs) g else binaryCombination gs bs

theorem binarySpanIffCombination {α : Type u} :
    ∀ (gs : List (BinaryVector α)) (d : BinaryVector α),
      binarySpan gs d ↔ ∃ bs : List Bool, bs.length = gs.length ∧ binaryCombination gs bs = d := by
  intro gs
  induction gs with
  | nil =>
    intro d
    constructor
    · intro hd
      change d = binaryZero at hd
      exact ⟨[], rfl, hd.symm⟩
    · intro h
      obtain ⟨bs, hl, he⟩ := h
      change d = binaryZero
      exact he.symm
  | cons g gs ih =>
    intro d
    constructor
    · intro hd
      change binarySpan gs d ∨ binarySpan gs (binaryAdd d g) at hd
      rcases hd with hd | hd
      · obtain ⟨bs, hl, he⟩ := (ih d).mp hd
        refine ⟨false :: bs, by simp [hl], ?_⟩
        exact he
      · obtain ⟨bs, hl, he⟩ := (ih (binaryAdd d g)).mp hd
        refine ⟨true :: bs, by simp [hl], ?_⟩
        change binaryAdd (binaryCombination gs bs) g = d
        rw [he]
        exact binaryAddCancel d g
    · intro h
      obtain ⟨bs, hl, he⟩ := h
      change binarySpan gs d ∨ binarySpan gs (binaryAdd d g)
      cases bs with
      | nil => simp at hl
      | cons b bs =>
        have hlen : bs.length = gs.length := by simpa using hl
        cases b with
        | false =>
          exact Or.inl ((ih d).mpr ⟨bs, hlen, he⟩)
        | true =>
          apply Or.inr
          apply (ih (binaryAdd d g)).mpr
          refine ⟨bs, hlen, ?_⟩
          change binaryAdd (binaryCombination gs bs) g = d at he
          rw [← he]
          exact (binaryAddCancel (binaryCombination gs bs) g).symm

theorem binarySystemSolvability {α : Type u} (gs : List (BinaryVector α))
    (d : BinaryVector α) :
    (∃ bs : List Bool, bs.length = gs.length ∧ binaryCombination gs bs = d) ↔
      ∀ f : BinaryFunctional α, (∀ g ∈ gs, f.eval g = false) → f.eval d = false :=
  (binarySpanIffCombination gs d).symm.trans (binarySpanAnnihilatorCriterion gs d)

theorem binarySystemPointwise {α : Type u} (gs : List (BinaryVector α))
    (d : BinaryVector α) :
    (∃ bs : List Bool, bs.length = gs.length ∧ ∀ i, binaryCombination gs bs i = d i) ↔
      ∀ f : BinaryFunctional α, (∀ g ∈ gs, f.eval g = false) → f.eval d = false := by
  constructor
  · intro h
    obtain ⟨bs, hl, hp⟩ := h
    exact (binarySystemSolvability gs d).mp ⟨bs, hl, funext hp⟩
  · intro h
    obtain ⟨bs, hl, he⟩ := (binarySystemSolvability gs d).mpr h
    refine ⟨bs, hl, ?_⟩
    intro i
    rw [he]

#print axioms binaryXorCancel
#print axioms binaryAddCancel
#print axioms binarySpanIffCombination
#print axioms binarySystemSolvability
#print axioms binarySystemPointwise

end AgentX.CycleDoubleCover

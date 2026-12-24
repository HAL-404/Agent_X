import EdgeBlocks

/- AX-0002: candidate explicit GF(2) dual equations for the compatibility matrix. -/
namespace AgentX.CycleDoubleCover

universe u

def dualBit {m : Nat} (f : BinaryFunctional (CompatibilityRow m)) (e : Fin m) (k : Fin 3) :
    Bool := f.eval (binaryUnit (e, k))

def dotThree (a b : Fin 3 → Bool) : Bool :=
  binaryXor (binaryXor (if b 2 then a 2 else false) (if b 1 then a 1 else false))
    (if b 0 then a 0 else false)

theorem edgeBlockDot {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (x : BinaryVector (CompatibilityRow m)) (e : Fin m) :
    edgeBlock f x e = dotThree (dualBit f e) (fun k => x (e,k)) := by
  have h : List.finRange 3 = [0, 1, 2] := by decide
  unfold edgeBlock
  rw [h]
  rfl

def edgeSum {α : Type u} (p : α → Bool) : List α → Bool
  | [] => false
  | e :: es => binaryXor (edgeSum p es) (p e)

theorem edgeBlockSumEq {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (x : BinaryVector (CompatibilityRow m)) (p : Fin m → Bool)
    (h : ∀ e, edgeBlock f x e = p e) (es : List (Fin m)) :
    edgeBlockSum f x es = edgeSum p es := by
  induction es with
  | nil => rfl
  | cons e es ih => simp only [edgeBlockSum, edgeSum, ih, h e]

theorem edgeSumAllZero {α : Type u} (p : α → Bool) (es : List α)
    (h : ∀ e ∈ es, p e = false) : edgeSum p es = false := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    have ht : ∀ j ∈ es, p j = false := by
      intro j hj
      exact h j (List.mem_cons.mpr (Or.inr hj))
    simp [edgeSum, ih ht, h e (by simp), binaryXor]

theorem edgeSumSingle {α : Type u} [DecidableEq α] (e : α) (b : Bool)
    (es : List α) (hn : es.Nodup) (hm : e ∈ es) :
    edgeSum (fun j => if j = e then b else false) es = b := by
  induction es with
  | nil => simp at hm
  | cons j js ih =>
    obtain ⟨hj, ht⟩ := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hm with he | he
    · subst j
      have hz : edgeSum (fun j => if j = e then b else false) js = false := by
        apply edgeSumAllZero
        intro k hk
        have hne : k ≠ e := by
          intro h
          subst k
          exact hj hk
        simp [hne]
      change binaryXor (edgeSum (fun j => if j = e then b else false) js)
        (if e = e then b else false) = b
      rw [hz, if_pos rfl]
      cases b <;> rfl
    · have hne : j ≠ e := by
        intro h
        subst j
        exact hj he
      change binaryXor (edgeSum (fun j => if j = e then b else false) js)
        (if j = e then b else false) = b
      rw [ih ht he, if_neg hne]
      cases b <;> rfl

theorem scalarBlock {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (edges : Fin m → CompatibilityEdge) (e j : Fin m) :
    edgeBlock f (scalarColumn edges e) j =
      if j = e then dotThree (dualBit f e) (edges e).flow else false := by
  rw [edgeBlockDot]
  by_cases h : j = e
  · subst j
    simp [dotThree, scalarColumn]
  · simp [dotThree, scalarColumn, h, binaryXor]

theorem scalarColumnEval {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (edges : Fin m → CompatibilityEdge) (e : Fin m) :
    f.eval (scalarColumn edges e) = dotThree (dualBit f e) (edges e).flow := by
  rw [compatibilityEdgeExpansion]
  rw [edgeBlockSumEq f (scalarColumn edges e)
    (fun j => if j = e then dotThree (dualBit f e) (edges e).flow else false)
    (scalarBlock f edges e)]
  exact edgeSumSingle e _ _ (axFinRangeNodup m) (List.mem_finRange e)

def isIncidentParity (edge : CompatibilityEdge) (v : Nat) : Bool :=
  binaryXor (decide (edge.u = v)) (decide (edge.v = v))

theorem translationBlock {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (edges : Fin m → CompatibilityEdge) (v : Nat) (k : Fin 3) (e : Fin m) :
    edgeBlock f (translationColumn edges v k) e =
      if isIncidentParity (edges e) v then dualBit f e k else false := by
  rw [edgeBlockDot]
  have hk : k = 0 ∨ k = 1 ∨ k = 2 := by
    have h : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide
    exact h k
  by_cases hu : (edges e).u = v <;> by_cases hv : (edges e).v = v <;>
    rcases hk with hk | hk | hk <;> subst k <;>
    simp [dotThree, translationColumn, isIncidentParity, hu, hv, binaryXor]

theorem translationColumnEval {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (edges : Fin m → CompatibilityEdge) (v : Nat) (k : Fin 3) :
    f.eval (translationColumn edges v k) =
      edgeSum (fun e => if isIncidentParity (edges e) v then dualBit f e k else false)
        (List.finRange m) := by
  rw [compatibilityEdgeExpansion]
  exact edgeBlockSumEq f (translationColumn edges v k) _
    (translationBlock f edges v k) _

theorem rhsColumnEval {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (edges : Fin m → CompatibilityEdge) :
    f.eval (compatibilityRhs edges) =
      edgeSum (fun e => dotThree (dualBit f e)
        (fun k => binaryXor ((edges e).offsetU k) ((edges e).offsetV k))) (List.finRange m) := by
  rw [compatibilityEdgeExpansion]
  apply edgeBlockSumEq
  intro e
  exact edgeBlockDot f (compatibilityRhs edges) e

#print axioms edgeBlockDot
#print axioms edgeBlockSumEq
#print axioms edgeSumAllZero
#print axioms edgeSumSingle
#print axioms scalarBlock
#print axioms scalarColumnEval
#print axioms translationBlock
#print axioms translationColumnEval
#print axioms rhsColumnEval

end AgentX.CycleDoubleCover

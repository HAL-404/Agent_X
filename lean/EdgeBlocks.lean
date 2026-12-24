import DualCoordinates

/- AX-0002: candidate uniqueness and edge-block expansion.
   Remove the duplicate-free enumeration hypothesis, then express
   functional evaluations as an XOR of three-coordinate edge blocks. -/
namespace AgentX.CycleDoubleCover

universe u

theorem axFinRangeNodup (n : Nat) : (List.finRange n).Nodup := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.finRange_succ]
    apply List.nodup_cons.mpr
    constructor
    · intro h
      obtain ⟨i, _, he⟩ := List.mem_map.mp h
      have hv := congrArg Fin.val he
      change i.val + 1 = 0 at hv
      omega
    · change List.Pairwise (fun a b : Fin (n + 1) => a ≠ b) ((List.finRange n).map Fin.succ)
      apply List.pairwise_map.mpr
      apply ih.imp
      intro a b hab he
      apply hab
      apply Fin.ext
      have hv := congrArg Fin.val he
      change a.val + 1 = b.val + 1 at hv
      omega

theorem compatibilityRowsNodup (m : Nat) : (compatibilityRows m).Nodup := by
  change List.Pairwise (fun r s : CompatibilityRow m => r ≠ s) (compatibilityRows m)
  unfold compatibilityRows
  apply List.pairwise_flatMap.mpr
  constructor
  · intro e he
    apply List.pairwise_map.mpr
    apply (axFinRangeNodup 3).imp
    intro a b hab heq
    exact hab (congrArg Prod.snd heq)
  · apply (axFinRangeNodup m).imp
    intro a b hab x hx y hy hxy
    obtain ⟨k, _, hk⟩ := List.mem_map.mp hx
    obtain ⟨l, _, hl⟩ := List.mem_map.mp hy
    rw [← hk, ← hl] at hxy
    exact hab (congrArg Prod.fst hxy)

theorem fullCompatibilityExpansion {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (x : BinaryVector (CompatibilityRow m)) :
    f.eval x = dualSum f x (compatibilityRows m) :=
  compatibilityFunctionalExpansion f x (compatibilityRowsNodup m)

theorem binaryXorAssoc (a b c : Bool) :
    binaryXor (binaryXor a b) c = binaryXor a (binaryXor b c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem dualSumAppend {α : Type u} [DecidableEq α] (f : BinaryFunctional α)
    (x : BinaryVector α) (xs ys : List α) :
    dualSum f x (xs ++ ys) = binaryXor (dualSum f x ys) (dualSum f x xs) := by
  induction xs with
  | nil => simp [dualSum, binaryXorRightFalse]
  | cons i xs ih =>
    simp only [List.cons_append, dualSum, ih]
    exact binaryXorAssoc _ _ _

def edgeBlock {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (x : BinaryVector (CompatibilityRow m)) (e : Fin m) : Bool :=
  dualSum f x ((List.finRange 3).map (fun k => (e, k)))

def edgeBlockSum {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (x : BinaryVector (CompatibilityRow m)) : List (Fin m) → Bool
  | [] => false
  | e :: es => binaryXor (edgeBlockSum f x es) (edgeBlock f x e)

theorem dualSumBlocks {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (x : BinaryVector (CompatibilityRow m)) (es : List (Fin m)) :
    dualSum f x (es.flatMap (fun e => (List.finRange 3).map (fun k => (e, k)))) =
      edgeBlockSum f x es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    change dualSum f x (((List.finRange 3).map (fun k => (e, k))) ++
      es.flatMap (fun e => (List.finRange 3).map (fun k => (e, k)))) =
      binaryXor (edgeBlockSum f x es) (edgeBlock f x e)
    rw [dualSumAppend, ih] <;> rfl

theorem compatibilityEdgeExpansion {m : Nat} (f : BinaryFunctional (CompatibilityRow m))
    (x : BinaryVector (CompatibilityRow m)) :
    f.eval x = edgeBlockSum f x (List.finRange m) := by
  rw [fullCompatibilityExpansion]
  unfold compatibilityRows
  exact dualSumBlocks f x (List.finRange m)

#print axioms axFinRangeNodup
#print axioms compatibilityRowsNodup
#print axioms fullCompatibilityExpansion
#print axioms binaryXorAssoc
#print axioms dualSumAppend
#print axioms dualSumBlocks
#print axioms compatibilityEdgeExpansion

end AgentX.CycleDoubleCover

import CompatibilityMatrix

/- AX-0002: candidate finite coordinate expansion of additive functionals.
   An explicit exhaustive duplicate-free list is the finite basis witness.
   No cubic flow assumptions are needed for this algebraic step. -/
namespace AgentX.CycleDoubleCover

universe u

def binaryUnit {α : Type u} [DecidableEq α] (i : α) : BinaryVector α :=
  fun j => decide (j = i)

def weightedUnit {α : Type u} [DecidableEq α] (x : BinaryVector α) (i : α) :
    BinaryVector α := fun j => if j = i then x i else false

def restrictedVector {α : Type u} [DecidableEq α]
    (keys : List α) (x : BinaryVector α) : BinaryVector α :=
  fun j => if j ∈ keys then x j else false

def dualSum {α : Type u} [DecidableEq α] (f : BinaryFunctional α)
    (x : BinaryVector α) : List α → Bool
  | [] => false
  | i :: keys => binaryXor (dualSum f x keys)
      (if x i then f.eval (binaryUnit i) else false)

theorem restrictedCons {α : Type u} [DecidableEq α] (x : BinaryVector α)
    (i : α) (keys : List α) (hi : i ∉ keys) :
    restrictedVector (i :: keys) x =
      binaryAdd (restrictedVector keys x) (weightedUnit x i) := by
  funext j
  by_cases hj : j = i
  · subst j
    simp [restrictedVector, weightedUnit, binaryAdd, hi, binaryXor]
  · by_cases hk : j ∈ keys
    · simp [restrictedVector, weightedUnit, binaryAdd, hj, hk, binaryXorRightFalse]
    · simp [restrictedVector, weightedUnit, binaryAdd, hj, hk, binaryXorRightFalse]

theorem weightedUnitEval {α : Type u} [DecidableEq α] (f : BinaryFunctional α)
    (x : BinaryVector α) (i : α) :
    f.eval (weightedUnit x i) = (if x i then f.eval (binaryUnit i) else false) := by
  cases h : x i with
  | false =>
    have he : weightedUnit x i = binaryZero := by
      funext j
      simp [weightedUnit, binaryZero, h]
    simp [he, h, f.zero]
  | true =>
    have he : weightedUnit x i = binaryUnit i := by
      funext j
      by_cases hj : j = i <;> simp [weightedUnit, binaryUnit, h, hj]
    simp [he, h]

theorem restrictedFunctionalExpansion {α : Type u} [DecidableEq α]
    (f : BinaryFunctional α) (x : BinaryVector α) :
    ∀ keys : List α, keys.Nodup →
      f.eval (restrictedVector keys x) = dualSum f x keys := by
  intro keys
  induction keys with
  | nil =>
    intro hn
    have he : restrictedVector ([] : List α) x = binaryZero := by
      funext j
      simp [restrictedVector, binaryZero]
    rw [he]
    exact f.zero
  | cons i keys ih =>
    intro hn
    obtain ⟨hi, ht⟩ := List.nodup_cons.mp hn
    rw [restrictedCons x i keys hi, f.add, ih ht, weightedUnitEval]
    rfl

theorem functionalCoordinateExpansion {α : Type u} [DecidableEq α]
    (f : BinaryFunctional α) (x : BinaryVector α) (keys : List α)
    (hn : keys.Nodup) (hc : ∀ i : α, i ∈ keys) :
    f.eval x = dualSum f x keys := by
  have he : restrictedVector keys x = x := by
    funext j
    simp [restrictedVector, hc j]
  have h := restrictedFunctionalExpansion f x keys hn
  rw [he] at h
  exact h

def compatibilityRows (m : Nat) : List (CompatibilityRow m) :=
  (List.finRange m).flatMap (fun e => (List.finRange 3).map (fun k => (e, k)))

theorem compatibilityRowsCover (m : Nat) :
    ∀ r : CompatibilityRow m, r ∈ compatibilityRows m := by
  intro r
  unfold compatibilityRows
  apply List.mem_flatMap.mpr
  exact ⟨r.1, List.mem_finRange r.1, List.mem_map.mpr ⟨r.2, List.mem_finRange r.2, rfl⟩⟩

/- Uniqueness of the concrete row enumeration is a separate obligation.
   The coefficients f(unit(e,k)) are the edge dual coordinates. -/
theorem compatibilityFunctionalExpansion {m : Nat}
    (f : BinaryFunctional (CompatibilityRow m)) (x : BinaryVector (CompatibilityRow m))
    (hn : (compatibilityRows m).Nodup) :
    f.eval x = dualSum f x (compatibilityRows m) :=
  functionalCoordinateExpansion f x (compatibilityRows m) hn (compatibilityRowsCover m)

#print axioms restrictedCons
#print axioms weightedUnitEval
#print axioms restrictedFunctionalExpansion
#print axioms functionalCoordinateExpansion
#print axioms compatibilityRowsCover
#print axioms compatibilityFunctionalExpansion

end AgentX.CycleDoubleCover

import BinarySystem

/- AX-0002: candidate matrix for the graph compatibility equations.
   Row (e,k) is coordinate k of edge e, with independent edge IDs even
   for parallel edges. A vertex translation has three Boolean coordinates;
   an edge scalar has one. Offsets and flows are supplied as three bits.
   This file does not yet prove the annihilator condition from cubic flow
   conservation, nor reconstruct the cycles. -/
namespace AgentX.CycleDoubleCover

structure CompatibilityEdge where
  u : Nat
  v : Nat
  flow : Fin 3 → Bool
  offsetU : Fin 3 → Bool
  offsetV : Fin 3 → Bool

abbrev CompatibilityRow (m : Nat) := Fin m × Fin 3

def translationColumn {m : Nat} (edges : Fin m → CompatibilityEdge)
    (v : Nat) (k : Fin 3) : BinaryVector (CompatibilityRow m) :=
  fun r =>
    if r.2 = k then
      binaryXor (decide ((edges r.1).u = v)) (decide ((edges r.1).v = v))
    else false

def scalarColumn {m : Nat} (edges : Fin m → CompatibilityEdge)
    (e : Fin m) : BinaryVector (CompatibilityRow m) :=
  fun r => if r.1 = e then (edges r.1).flow r.2 else false

def compatibilityRhs {m : Nat} (edges : Fin m → CompatibilityEdge) :
    BinaryVector (CompatibilityRow m) :=
  fun r => binaryXor ((edges r.1).offsetU r.2) ((edges r.1).offsetV r.2)

def compatibilityColumns {m : Nat} (vertices : List Nat)
    (edges : Fin m → CompatibilityEdge) : List (BinaryVector (CompatibilityRow m)) :=
  (vertices.flatMap (fun v => (List.finRange 3).map (translationColumn edges v))) ++
    (List.finRange m).map (scalarColumn edges)

theorem translationColumnMem {m : Nat} (vertices : List Nat)
    (edges : Fin m → CompatibilityEdge) (v : Nat) (hv : v ∈ vertices) (k : Fin 3) :
    translationColumn edges v k ∈ compatibilityColumns vertices edges := by
  unfold compatibilityColumns
  apply List.mem_append.mpr
  left
  apply List.mem_flatMap.mpr
  exact ⟨v, hv, List.mem_map.mpr ⟨k, List.mem_finRange k, rfl⟩⟩

theorem scalarColumnMem {m : Nat} (vertices : List Nat)
    (edges : Fin m → CompatibilityEdge) (e : Fin m) :
    scalarColumn edges e ∈ compatibilityColumns vertices edges := by
  unfold compatibilityColumns
  apply List.mem_append.mpr
  right
  exact List.mem_map.mpr ⟨e, List.mem_finRange e, rfl⟩

/- The complete column annihilator condition is exactly the conjunction
   of the vertex-translation and edge-scalar annihilator conditions. -/
theorem compatibilityAnnihilator {m : Nat} (vertices : List Nat)
    (edges : Fin m → CompatibilityEdge) (f : BinaryFunctional (CompatibilityRow m)) :
    (∀ col ∈ compatibilityColumns vertices edges, f.eval col = false) ↔
      (∀ v ∈ vertices, ∀ k, f.eval (translationColumn edges v k) = false) ∧
      (∀ e, f.eval (scalarColumn edges e) = false) := by
  constructor
  · intro h
    constructor
    · intro v hv k
      exact h _ (translationColumnMem vertices edges v hv k)
    · intro e
      exact h _ (scalarColumnMem vertices edges e)
  · intro h col hc
    obtain ⟨hv, he⟩ := h
    unfold compatibilityColumns at hc
    rcases List.mem_append.mp hc with hc | hc
    · obtain ⟨v, hvm, hcm⟩ := List.mem_flatMap.mp hc
      obtain ⟨k, _, hk⟩ := List.mem_map.mp hcm
      rw [← hk]
      exact hv v hvm k
    · obtain ⟨e, _, hce⟩ := List.mem_map.mp hc
      rw [← hce]
      exact he e

theorem compatibilityMatrixSolvability {m : Nat} (vertices : List Nat)
    (edges : Fin m → CompatibilityEdge) :
    (∃ bs : List Bool, bs.length = (compatibilityColumns vertices edges).length ∧
      ∀ r, binaryCombination (compatibilityColumns vertices edges) bs r =
        compatibilityRhs edges r) ↔
    ∀ f : BinaryFunctional (CompatibilityRow m),
      (∀ v ∈ vertices, ∀ k, f.eval (translationColumn edges v k) = false) →
      (∀ e, f.eval (scalarColumn edges e) = false) →
      f.eval (compatibilityRhs edges) = false := by
  constructor
  · intro h f hv he
    have ha := (binarySystemPointwise (compatibilityColumns vertices edges)
      (compatibilityRhs edges)).mp h
    exact ha f ((compatibilityAnnihilator vertices edges f).mpr ⟨hv, he⟩)
  · intro h
    apply (binarySystemPointwise (compatibilityColumns vertices edges)
      (compatibilityRhs edges)).mpr
    intro f hf
    obtain ⟨hv, he⟩ := (compatibilityAnnihilator vertices edges f).mp hf
    exact h f hv he

#print axioms translationColumnMem
#print axioms scalarColumnMem
#print axioms compatibilityAnnihilator
#print axioms compatibilityMatrixSolvability

end AgentX.CycleDoubleCover

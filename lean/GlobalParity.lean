import Std

/- AX-0002: candidate formalization of the global parity cancellation step.
   The incidence-permutation premise is explicit. This is not yet a graph
   incidence theorem, a finite-dimensional duality theorem, or a CDC proof. -/

namespace AgentX.CycleDoubleCover

def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

def doubleEntries : List Nat → List Nat
  | [] => []
  | x :: xs => x :: x :: doubleEntries xs

def flattenRows : List (List Nat) → List Nat
  | [] => []
  | row :: rows => row ++ flattenRows rows

def vertexResidues (rows : List (List Nat)) : List Nat :=
  rows.map (fun row => total row % 2)

theorem totalAppend (xs ys : List Nat) :
    total (xs ++ ys) = total xs + total ys := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    simp [total, ih, Nat.add_assoc]

theorem totalDouble (xs : List Nat) :
    total (doubleEntries xs) = 2 * total xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [doubleEntries, total, ih]
    omega

theorem totalPermutation {xs ys : List Nat} (h : List.Perm xs ys) :
    total xs = total ys := by
  induction h with
  | nil => rfl
  | cons x h ih =>
    simp [total, ih]
  | swap x y l =>
    simp only [total]
    omega
  | trans h₁ h₂ ih₁ ih₂ =>
    exact ih₁.trans ih₂

theorem vertexParity (rows : List (List Nat)) :
    total (vertexResidues rows) % 2 = total (flattenRows rows) % 2 := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    simp only [vertexResidues, List.map_cons, total, flattenRows, totalAppend] at *
    omega

/- Every incidence occurs in some vertex row. If the flattened incidences
   are a permutation of the list containing every edge indicator twice,
   the sum of the vertex parities is zero modulo two. -/
theorem globalParityCancellation (rows : List (List Nat)) (edges : List Nat)
    (hIncidence : List.Perm (flattenRows rows) (doubleEntries edges)) :
    total (vertexResidues rows) % 2 = 0 := by
  rw [vertexParity rows, totalPermutation hIncidence, totalDouble edges]
  omega

/- Bridge to contributions supplied by the local parity identity. The
   equality of contributions to the residues must be established separately
   for a chosen graph and dual assignment. -/
theorem globalContributionCancellation (rows : List (List Nat)) (edges contributions : List Nat)
    (hLocal : contributions = vertexResidues rows)
    (hIncidence : List.Perm (flattenRows rows) (doubleEntries edges)) :
    total contributions % 2 = 0 := by
  rw [hLocal]
  exact globalParityCancellation rows edges hIncidence

#print axioms totalAppend
#print axioms totalDouble
#print axioms totalPermutation
#print axioms vertexParity
#print axioms globalParityCancellation
#print axioms globalContributionCancellation

end AgentX.CycleDoubleCover

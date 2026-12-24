import StrongBSDLinear

/- SBSD-04: exact rank-two integer determinant and lattice-change models.
   These algebraic identities are not BSD or a proof of an arithmetic height comparison.
   Candidate declarations pending Lean 4.34.1 verification. -/
namespace AgentX.StrongBSD

structure Mat2 where
  a : Int
  b : Int
  c : Int
  d : Int

def Mat2.det (A : Mat2) : Int := detTwo A.a A.b A.c A.d

def Mat2.transpose (A : Mat2) : Mat2 :=
  ⟨A.a, A.c, A.b, A.d⟩

def Mat2.mul (A B : Mat2) : Mat2 :=
  ⟨A.a * B.a + A.b * B.c, A.a * B.b + A.b * B.d,
    A.c * B.a + A.d * B.c, A.c * B.b + A.d * B.d⟩

theorem detTranspose (A : Mat2) : A.transpose.det = A.det := by
  simp only [Mat2.transpose, Mat2.det, detTwo, Int.mul_comm A.c A.b]

theorem detMultiplicative (A B : Mat2) :
    (A.mul B).det = A.det * B.det := by
  simp only [Mat2.mul, Mat2.det, detTwo, Int.mul_add, Int.add_mul,
    Int.mul_sub, Int.sub_mul, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm] <;> omega

theorem determinantLatticeChange (G A : Mat2) :
    ((A.transpose.mul G).mul A).det = A.det * A.det * G.det := by
  rw [detMultiplicative, detMultiplicative, detTranspose]
  simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]

theorem unimodularPreservesDet (G A : Mat2)
    (h : A.det = 1 ∨ A.det = -1) :
    ((A.transpose.mul G).mul A).det = G.det := by
  rw [determinantLatticeChange]
  rcases h with h | h <;> rw [h] <;> simp

theorem twoRowKernelTrivial (a b c d x y : Int)
    (hdet : detTwo a b c d ≠ 0)
    (h1 : a * x + b * y = 0) (h2 : c * x + d * y = 0) :
    x = 0 ∧ y = 0 := by
  have hx : detTwo a b c d * x = 0 := by
    calc
      detTwo a b c d * x = d * (a * x + b * y) - b * (c * x + d * y) := by
        rw [detTwo, Int.sub_mul]
        simp only [Int.mul_add, Int.mul_sub, Int.mul_assoc,
          Int.mul_left_comm, Int.mul_comm] <;> omega
      _ = 0 := by simp [h1, h2]
  have hy : detTwo a b c d * y = 0 := by
    calc
      detTwo a b c d * y = a * (c * x + d * y) - c * (a * x + b * y) := by
        rw [detTwo, Int.sub_mul]
        simp only [Int.mul_add, Int.mul_sub, Int.mul_assoc,
          Int.mul_left_comm, Int.mul_comm] <;> omega
      _ = 0 := by simp [h1, h2]
  exact ⟨(Int.mul_eq_zero.mp hx).resolve_left hdet,
    (Int.mul_eq_zero.mp hy).resolve_left hdet⟩

/- A basis of a sublattice of index two scales the identity Gram determinant by four. -/
theorem indexTwoExample :
    (((Mat2.transpose ⟨2, 0, 0, 1⟩).mul ⟨1, 0, 0, 1⟩).mul ⟨2, 0, 0, 1⟩).det = 4 := by
  decide

#print axioms detTranspose
#print axioms detMultiplicative
#print axioms determinantLatticeChange
#print axioms unimodularPreservesDet
#print axioms twoRowKernelTrivial
#print axioms indexTwoExample

end AgentX.StrongBSD

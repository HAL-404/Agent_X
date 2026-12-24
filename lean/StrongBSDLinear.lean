import Lean

/- SBSD-02: elementary integer models of two higher-rank obstructions.
   These are not claims about elliptic curves, p-adic Selmer groups, or BSD.
   Both declarations checked in the researcher's Lean 4.34.1 Codespace. -/
namespace AgentX.StrongBSD

theorem oneRowKernel (a b : Int) :
    ∃ x y : Int, (x ≠ 0 ∨ y ≠ 0) ∧ a * x + b * y = 0 := by
  by_cases h : b = 0
  · exact ⟨0, 1, Or.inr (by decide), by simp [h]⟩
  · refine ⟨b, -a, Or.inl h, ?_⟩
    rw [Int.mul_neg, Int.mul_comm a b] <;> omega

def detTwo (a b c d : Int) : Int := a * d - b * c

theorem nonzeroDiagonalDegenerate :
    (1 : Int) ≠ 0 ∧ detTwo 1 1 1 1 = 0 := by decide

#print axioms oneRowKernel
#print axioms nonzeroDiagonalDegenerate

end AgentX.StrongBSD

-- Infrastructure smoke test only; this is not verification of an open problem.
theorem agentX_add_zero (n : Nat) : n + 0 = n := by
  rfl

#print axioms agentX_add_zero

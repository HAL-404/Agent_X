import Std

/- AX-0002: independent finite formalization candidate for the local parity identity.
   Coordinates are represented by natural numbers 0 through 7.
   This file does not prove the entire Cycle Double Cover Conjecture. -/

namespace AgentX.CycleDoubleCover

def bit (n k : Nat) : Nat := (n / (2 ^ k)) % 2

def xor3 (a b : Nat) : Nat :=
  ((bit a 0 + bit b 0) % 2) +
  2 * ((bit a 1 + bit b 1) % 2) +
  4 * ((bit a 2 + bit b 2) % 2)

def pairing (a b : Nat) : Nat :=
  (bit a 0 * bit b 0 + bit a 1 * bit b 1 + bit a 2 * bit b 2) % 2

def nonzeroBit (n : Nat) : Nat := if n = 0 then 0 else 1

def localClaim (x y a b : Nat) : Prop :=
  x ≠ 0 → y ≠ 0 → x ≠ y →
  pairing a x = 0 →
  pairing b y = 0 →
  pairing (xor3 a b) (xor3 x y) = 0 →
  pairing b x = (nonzeroBit a + nonzeroBit b + nonzeroBit (xor3 a b)) % 2

instance (x y a b : Nat) : Decidable (localClaim x y a b) := by
  unfold localClaim
  infer_instance

/- Quantifies over all 8^4 encoded tuples, checking the implication for
   every tuple. The antecedent selects exactly the admissible configurations.
   Ordinary decide is intended to construct a kernel-checked proof; unlike
   native_decide, it does not use an external native computation oracle. -/
set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem localParity :
    ∀ x ∈ List.range 8,
      ∀ y ∈ List.range 8,
        ∀ a ∈ List.range 8,
          ∀ b ∈ List.range 8,
            localClaim x y a b := by
  decide

#print axioms localParity

end AgentX.CycleDoubleCover

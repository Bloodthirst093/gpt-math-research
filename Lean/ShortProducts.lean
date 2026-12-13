import Std

namespace ResearchKernels.ShortProducts

/-- Exact quotient/remainder separation. No approximations to either digit. -/
theorem separate_digits (base s s' q q' : Nat)
    (hq : q < base) (hq' : q' < base)
    (h : base*s+q = base*s'+q') : s = s' ∧ q = q' := by
  have hb : 0 < base := by omega
  have decomp (x y : Nat) (hy : y < base) : (base*x+y) % base = y := by
    rw [Nat.add_mod, Nat.mul_mod_right, Nat.zero_add, Nat.mod_mod, Nat.mod_eq_of_lt hy]
  have e := congrArg (· % base) h
  rw [decomp s q hq, decomp s' q' hq'] at e
  have m : base*s = base*s' := by omega
  exact ⟨Nat.eq_of_mul_eq_mul_left hb m, e⟩

/-- Expand two product terms around a common base. -/
theorem two_product_expansion (t a b c d : Int) :
    (t+a)*(t+b)+(t+c)*(t+d) =
      2*t*t + t*(a+b+c+d) + (a*b+c*d) := by
  grind

#print axioms separate_digits
#print axioms two_product_expansion
end ResearchKernels.ShortProducts

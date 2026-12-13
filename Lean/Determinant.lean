import Std

namespace ResearchKernels.Determinant

/-- A common affine offset drops out when two constraints are subtracted. -/
theorem offset_subtraction (a b x y t : Int) :
    (a*x + b*y + t) - t = a*x + b*y := by omega

/-- Multiplying through by an integer minor recovers each coordinate. -/
theorem recover_first (a b c d x y : Int) :
    d * (a*x + b*y) - b * (c*x + d*y) = (a*d-b*c)*x := by
  grind

theorem recover_second (a b c d x y : Int) :
    a * (c*x + d*y) - c * (a*x + b*y) = (a*d-b*c)*y := by
  grind

#print axioms offset_subtraction
#print axioms recover_first
#print axioms recover_second
end ResearchKernels.Determinant

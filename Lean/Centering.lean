import Std

namespace ResearchKernels.Centering

/-- Center a product without dropping the signs of the correction terms. -/
theorem expand_three (a b c u v w : Int) :
    (a-u)*(b-v)*(c-w) =
      a*b*c - u*b*c - a*v*c - a*b*w + u*v*c + u*b*w + a*v*w - u*v*w := by
  grind

/-- If four terms have equal total, opposite equal terms may be removed. -/
theorem cancel_equal_opposite (a b c d x y : Int)
    (h : a+b+x = c+d+y) (e : x = y) : a+b = c+d := by
  omega

#print axioms expand_three
#print axioms cancel_equal_opposite
end ResearchKernels.Centering

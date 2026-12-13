import Std

namespace Study

theorem sumCollision_iff_equalDifferences (a b c d : Int) :
    a + b = c + d ↔ a - c = d - b := by
  omega

theorem sumCollision_iff_commonTranslation (a b c d t : Int) :
    (a + t) + (b + t) = (c + t) + (d + t) ↔ a + b = c + d := by
  omega

theorem dvd_difference_of_dvd_with_common_offset (m x y t : Int)
    (hx : m ∣ x + t) (hy : m ∣ y + t) : m ∣ x - y := by
  obtain ⟨u, hu⟩ := hx
  obtain ⟨v, hv⟩ := hy
  refine ⟨u - v, ?_⟩
  rw [Int.mul_sub]
  omega

#print axioms sumCollision_iff_equalDifferences
#print axioms sumCollision_iff_commonTranslation
#print axioms dvd_difference_of_dvd_with_common_offset

end Study

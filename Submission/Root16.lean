import Submission.Gen21s16.All

namespace Snaky.Gen21s16

/-- Root height bound for the generated 21 × 21 table. -/
theorem root_height : (getK 11655).all (fun c => decide (c.h ≤ 16)) = true := by
  decide +kernel

end Snaky.Gen21s16

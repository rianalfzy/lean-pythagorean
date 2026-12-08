import Mathlib.Analysis.InnerProductSpace.Basic

open scoped InnerProductSpace

/-- The Pythagorean theorem for two perpendicular vectors in a real
inner product space.

If `u` and `v` are the two legs of a right triangle, placed tail to tail,
then `u + v` is the hypotenuse vector. The hypothesis says that the legs
are perpendicular. The conclusion says that the squared length of the
hypotenuse is the sum of the squared lengths of the legs. -/
theorem pythagorean {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] (u v : E)
    (h : ⟪u, v⟫_ℝ = 0) :
    ‖u + v‖ ^ 2 = ‖u‖ ^ 2 + ‖v‖ ^ 2 := by
  -- Perpendicularity is symmetric, so the other cross term is also zero.
  have hsymm : ⟪v, u⟫_ℝ = 0 := by
    rw [real_inner_comm]
    exact h
  calc
    ‖u + v‖ ^ 2 = ⟪u + v, u + v⟫_ℝ := by
      rw [real_inner_self_eq_norm_sq]
    _ = ⟪u, u⟫_ℝ + ⟪u, v⟫_ℝ + ⟪v, u⟫_ℝ + ⟪v, v⟫_ℝ := by
      simp [inner_add_left, inner_add_right]
      ring
    _ = ‖u‖ ^ 2 + ‖v‖ ^ 2 := by
      rw [h, hsymm, real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq]
      ring

#print axioms pythagorean

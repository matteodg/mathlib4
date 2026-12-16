/-
Copyright (c) 2026 Matteo Di Giovinazzo. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Matteo Di Giovinazzo
-/
module

public import Mathlib.Geometry.Euclidean.Sphere.Ptolemy

set_option doc.verso true
set_option doc.verso.suggestions false

/-!
# Van Schooten's theorem

This file proves Van Schooten's theorem: if `a`, `b`, `c` are the vertices of an equilateral
triangle and `p` is a point on the arc `bc` of its circumcircle that does not contain `a`, then
the distance from `p` to `a` is the sum of the distances from `p` to `b` and to `c`.

## Main theorems

* `dist_eq_add_dist_of_cospherical_of_dist_eq`: Van Schooten's theorem (Wiedijk 1000+,
  Q15844093).
* `dist_eq_add_dist_of_cospherical_of_sbtw`: the same, with the crossing of the diagonals
  stated using `Sbtw`.

## References

* https://en.wikipedia.org/wiki/Van_Schooten%27s_theorem
-/

public section

open Real

open scoped EuclideanGeometry RealInnerProductSpace Real

namespace EuclideanGeometry

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable {P : Type*} [MetricSpace P] [NormedAddTorsor V P]

/-- **Van Schooten's theorem**. If `a`, `b`, `c` form an equilateral triangle and `p` lies on
its circumcircle, on the arc `bc` not containing `a` (expressed by the diagonals `ap` and `bc`
of the quadrilateral `abpc` crossing at a point `x`), then `dist a p = dist b p + dist c p`. -/
theorem dist_eq_add_dist_of_cospherical_of_dist_eq {a b c p x : P}
    (hab : dist a b = dist b c) (hbc : dist b c = dist c a) (ha : a ≠ b)
    (h : Cospherical ({a, b, p, c} : Set P)) (hapx : ∠ a x p = π) (hbxc : ∠ b x c = π) :
    dist a p = dist b p + dist c p := by
  have hp := mul_dist_add_mul_dist_eq_mul_dist_of_cospherical h hapx hbxc
  rw [← hbc, ← hab, dist_comm p c] at hp
  refine mul_right_cancel₀ (dist_ne_zero.2 ha) ?_
  linear_combination -hp

/-- **Van Schooten's theorem**, with the crossing of the diagonals `ap` and `bc` of the
quadrilateral `abpc` at `x` expressed using strict betweenness. -/
theorem dist_eq_add_dist_of_cospherical_of_sbtw {a b c p x : P}
    (hab : dist a b = dist b c) (hbc : dist b c = dist c a) (ha : a ≠ b)
    (h : Cospherical ({a, b, p, c} : Set P)) (hapx : Sbtw ℝ a x p) (hbxc : Sbtw ℝ b x c) :
    dist a p = dist b p + dist c p :=
  dist_eq_add_dist_of_cospherical_of_dist_eq hab hbc ha h hapx.angle₁₂₃_eq_pi
    hbxc.angle₁₂₃_eq_pi

end EuclideanGeometry

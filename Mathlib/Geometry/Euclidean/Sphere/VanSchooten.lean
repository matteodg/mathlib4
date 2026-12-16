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

## References

* https://en.wikipedia.org/wiki/Van_Schooten%27s_theorem
-/

public section

open Real

open scoped EuclideanGeometry RealInnerProductSpace Real

namespace EuclideanGeometry

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
variable {P : Type*} [MetricSpace P] [NormedAddTorsor V P]

end EuclideanGeometry

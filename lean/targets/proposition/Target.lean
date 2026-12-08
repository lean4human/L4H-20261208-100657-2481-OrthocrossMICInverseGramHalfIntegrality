import Mathlib.Analysis.Matrix.Order

open Matrix Complex
open scoped MatrixOrder ComplexOrder

abbrev OrthocrossHalfInteger.Pair (d : ℕ) := {p : Fin d × Fin d // p.1 < p.2}

/-- Basis projectors, followed by one real and one imaginary cross projector per pair. -/
abbrev OrthocrossHalfInteger.Index (d : ℕ) :=
  Fin d ⊕ OrthocrossHalfInteger.Pair d ⊕ OrthocrossHalfInteger.Pair d

noncomputable def OrthocrossHalfInteger.vector {d : ℕ} :
    OrthocrossHalfInteger.Index d → Fin d → ℂ
  | .inl j => Pi.single j 1
  | .inr (.inl p) => Pi.single p.1.1 1 + Pi.single p.1.2 1
  | .inr (.inr p) => Pi.single p.1.1 1 + Pi.single p.1.2 I

noncomputable def OrthocrossHalfInteger.weight {d : ℕ} :
    OrthocrossHalfInteger.Index d → ℂ
  | .inl _ => 1
  | .inr _ => 1 / 2

noncomputable def OrthocrossHalfInteger.projector {d : ℕ}
    (U : Matrix (Fin d) (Fin d) ℂ) (α : OrthocrossHalfInteger.Index d) :
    Matrix (Fin d) (Fin d) ℂ :=
  OrthocrossHalfInteger.weight α •
    vecMulVec (U *ᵥ OrthocrossHalfInteger.vector α) (star (U *ᵥ OrthocrossHalfInteger.vector α))

noncomputable def OrthocrossHalfInteger.frame {d : ℕ}
    (U : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  ∑ α, OrthocrossHalfInteger.projector U α

noncomputable def OrthocrossHalfInteger.effect {d : ℕ}
    (U : Matrix (Fin d) (Fin d) ℂ) (α : OrthocrossHalfInteger.Index d) :
    Matrix (Fin d) (Fin d) ℂ :=
  let S := CFC.sqrt ((OrthocrossHalfInteger.frame U)⁻¹)
  S * OrthocrossHalfInteger.projector U α * S

noncomputable def OrthocrossHalfInteger.gram {d : ℕ}
    (U : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (OrthocrossHalfInteger.Index d) (OrthocrossHalfInteger.Index d) ℂ :=
  Matrix.of fun α β => (OrthocrossHalfInteger.effect U α * OrthocrossHalfInteger.effect U β).trace

/-- DeBrota, Fuchs and Stacey, arXiv:1812.08762v5, §3.2, Conjecture 3. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 0 < d → ∀ (U : Matrix.unitaryGroup (Fin d) ℂ),
    let G := OrthocrossHalfInteger.gram (U : Matrix (Fin d) (Fin d) ℂ)
    IsUnit G.det ∧ ∀ α β, ∃ z : ℤ, 2 * (G⁻¹) α β = (z : ℂ)

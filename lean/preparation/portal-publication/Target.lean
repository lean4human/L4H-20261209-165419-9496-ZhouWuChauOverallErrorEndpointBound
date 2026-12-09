import Mathlib

open scoped BigOperators ComplexOrder Matrix
open Matrix

/-- Rank-one projector onto the column for outcome `i`. -/
noncomputable def ZhouWuChauEndpoint.projector {d : ℕ}
    (a : unitaryGroup (Fin d) ℂ) (i : Fin d) : Matrix (Fin d) (Fin d) ℂ :=
  vecMulVec (fun k => a.val k i) (star (fun k => a.val k i))

open ZhouWuChauEndpoint

/-- The nonselective measurement map on matrices. -/
noncomputable def ZhouWuChauEndpoint.unread {d : ℕ}
    (c : unitaryGroup (Fin d) ℂ) (x : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d) (Fin d) ℂ :=
  ∑ k, projector c k * x * projector c k

/-- Density matrices are positive semidefinite and have trace one. -/
def ZhouWuChauEndpoint.IsDensity {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ρ.PosSemidef ∧ trace ρ = 1

/-- Infinity distance between the labeled outcome distributions. -/
noncomputable def ZhouWuChauEndpoint.errorAt {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ)
    (a c : unitaryGroup (Fin d) ℂ) : ℝ :=
  ⨆ i, |(trace (ρ * (projector a i - projector c i))).re|

/-- Infinity distance of the last measurement's distributions before and after the intermediate
measurement. The nonselective map acts on the final projector by cyclicity of trace. -/
noncomputable def ZhouWuChauEndpoint.disturbanceAt {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ)
    (c b : unitaryGroup (Fin d) ℂ) : ℝ :=
  ⨆ j, |(trace (ρ * (projector b j - unread c (projector b j)))).re|

/-- The worst labeled error over density matrices. -/
noncomputable def ZhouWuChauEndpoint.error {d : ℕ} (a c : unitaryGroup (Fin d) ℂ) : ℝ :=
  sSup {t | ∃ ρ, IsDensity ρ ∧ t = errorAt ρ a c}

/-- The worst disturbance over density matrices. -/
noncomputable def ZhouWuChauEndpoint.disturbance {d : ℕ} (c b : unitaryGroup (Fin d) ℂ) : ℝ :=
  sSup {t | ∃ ρ, IsDensity ρ ∧ t = disturbanceAt ρ c b}

/-- Overall error maximizes the sum evaluated in one common density matrix. -/
noncomputable def ZhouWuChauEndpoint.overallError {d : ℕ}
    (a c b : unitaryGroup (Fin d) ℂ) : ℝ :=
  sSup {t | ∃ ρ, IsDensity ρ ∧ t = errorAt ρ a c + disturbanceAt ρ c b}

/-- Relabel outcomes by permuting the columns of the measurement basis. -/
noncomputable def ZhouWuChauEndpoint.relabel {d : ℕ} (b : unitaryGroup (Fin d) ℂ)
    (π : Equiv.Perm (Fin d)) : unitaryGroup (Fin d) ℂ :=
  ⟨b.val.submatrix (Equiv.refl _) π, Matrix.submatrix_equiv_mem_unitary.mpr b.property⟩

/-- Endpoint error minimized over the relabelings of the second measurement. -/
noncomputable def ZhouWuChauEndpoint.relaxedError {d : ℕ}
    (a b : unitaryGroup (Fin d) ℂ) : ℝ :=
  ⨅ π : Equiv.Perm (Fin d), error a (relabel b π)

/-- Equation (52) of Conjecture 3 in arXiv:1509.03812v1. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ a c b : unitaryGroup (Fin d) ℂ,
    min (ZhouWuChauEndpoint.relaxedError a b) (ZhouWuChauEndpoint.disturbance a b) ≤
      ZhouWuChauEndpoint.overallError a c b

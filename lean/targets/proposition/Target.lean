import Mathlib

open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

/-- A density matrix is positive semidefinite with trace one. -/
def FuLuoDecoherenceConvexity.DensityState (n : Type*) [Fintype n] [DecidableEq n] :=
  {ρ : CStarMatrix n n ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- Equation (17) in the standard pointer basis. -/
noncomputable def FuLuoDecoherenceConvexity.J {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  1 + ∑ i, (((CFC.sqrt ρ) i i) ^ 2).re

/-- Basis labels for the tensor product of the environment factors. -/
abbrev FuLuoDecoherenceConvexity.EnvIdx {d : ℕ} (k : Fin d → ℕ) : Type :=
  (l : Fin d) → Fin (k l)

/-- Lift the local unitary for pointer i to the full environment. -/
noncomputable def FuLuoDecoherenceConvexity.liftE {d : ℕ} {k : Fin d → ℕ}
    (i : Fin d) (Ui : Matrix (Fin (k i)) (Fin (k i)) ℂ) :
    Matrix (FuLuoDecoherenceConvexity.EnvIdx k) (FuLuoDecoherenceConvexity.EnvIdx k) ℂ :=
  fun x y => if ∀ l, l ≠ i → x l = y l then Ui (x i) (y i) else 0

/-- Initial product state of the environment. -/
noncomputable def FuLuoDecoherenceConvexity.rhoE {d : ℕ} {k : Fin d → ℕ}
    (τ : (l : Fin d) → FuLuoDecoherenceConvexity.DensityState (Fin (k l))) :
    Matrix (FuLuoDecoherenceConvexity.EnvIdx k) (FuLuoDecoherenceConvexity.EnvIdx k) ℂ :=
  fun x y => ∏ l, (τ l).val (x l) (y l)

/-- Overlap from the trace in Equation (21). -/
noncomputable def FuLuoDecoherenceConvexity.omega {d : ℕ} {k : Fin d → ℕ}
    (τ : (l : Fin d) → FuLuoDecoherenceConvexity.DensityState (Fin (k l)))
    (U : (l : Fin d) → Matrix.unitaryGroup (Fin (k l)) ℂ) (i j : Fin d) : ℂ :=
  (FuLuoDecoherenceConvexity.liftE i (U i : Matrix (Fin (k i)) (Fin (k i)) ℂ) *
    FuLuoDecoherenceConvexity.rhoE τ *
    (FuLuoDecoherenceConvexity.liftE j (U j : Matrix (Fin (k j)) (Fin (k j)) ℂ)).conjTranspose).trace

/-- The Hadamard product giving the final system state in Equation (22). -/
noncomputable def FuLuoDecoherenceConvexity.finalState {d : ℕ} {k : Fin d → ℕ}
    (τ : (l : Fin d) → FuLuoDecoherenceConvexity.DensityState (Fin (k l)))
    (U : (l : Fin d) → Matrix.unitaryGroup (Fin (k l)) ℂ)
    (ρ : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  fun a b => ρ a b * FuLuoDecoherenceConvexity.omega τ U a b

/-- The increase in square-root classicality in Equation (27). -/
noncomputable def FuLuoDecoherenceConvexity.D {d : ℕ} {k : Fin d → ℕ}
    (τ : (l : Fin d) → FuLuoDecoherenceConvexity.DensityState (Fin (k l)))
    (U : (l : Fin d) → Matrix.unitaryGroup (Fin (k l)) ℂ)
    (ρ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  FuLuoDecoherenceConvexity.J (FuLuoDecoherenceConvexity.finalState τ U ρ) -
    FuLuoDecoherenceConvexity.J ρ

/-- Fu and Luo's convexity conjecture after Proposition 3. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (k : Fin d → ℕ) (τ : (l : Fin d) → FuLuoDecoherenceConvexity.DensityState (Fin (k l)))
    (U : (l : Fin d) → Matrix.unitaryGroup (Fin (k l)) ℂ)
    (ρ σ : FuLuoDecoherenceConvexity.DensityState (Fin d)) (t : ℝ),
    0 ≤ t → t ≤ 1 →
      FuLuoDecoherenceConvexity.D τ U (CStarMatrix.ofMatrix.symm (t • ρ.val + (1 - t) • σ.val)) ≤
        t * FuLuoDecoherenceConvexity.D τ U (CStarMatrix.ofMatrix.symm ρ.val) +
          (1 - t) * FuLuoDecoherenceConvexity.D τ U (CStarMatrix.ofMatrix.symm σ.val)

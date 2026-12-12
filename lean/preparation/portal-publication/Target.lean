import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.LinearAlgebra.Basis.Basic

open MvPolynomial
open scoped BigOperators

abbrev BeluhovPositiveKernel.Parameters := MvPolynomial (Fin 3) ℚ
abbrev BeluhovPositiveKernel.K := FractionRing BeluhovPositiveKernel.Parameters

noncomputable def BeluhovPositiveKernel.parameter (j : Fin 3) : BeluhovPositiveKernel.K :=
  algebraMap BeluhovPositiveKernel.Parameters BeluhovPositiveKernel.K (X j)

structure BeluhovPositiveKernel.GRType where
  n₁ : ℕ
  n₂ : ℕ
  n₃ : ℕ

def BeluhovPositiveKernel.order (t : BeluhovPositiveKernel.GRType) : ℕ :=
  t.n₁ + t.n₂ + t.n₃

def BeluhovPositiveKernel.proper (t : BeluhovPositiveKernel.GRType) : Prop :=
  0 < t.n₁ ∧ 0 < t.n₂ ∧ 0 < t.n₃ ∧
  Nat.gcd t.n₁ (Nat.gcd t.n₂ t.n₃) = 1 ∧
  t.n₁ ≠ t.n₂ ∧ t.n₁ ≠ t.n₃ ∧ t.n₂ ≠ t.n₃

abbrev BeluhovPositiveKernel.Exp (n : ℕ) := Fin n → Fin (n + 1)

/-- Total degree, index weight and the two parity weights for odd order. -/
def BeluhovPositiveKernel.admissible {n : ℕ} (d : BeluhovPositiveKernel.Exp n) : Prop :=
  (∑ i : Fin n, (d i).val) = n ∧
  (∑ i : Fin n, i.val * (d i).val) = n * (n - 1) / 2 ∧
  (n % 2 = 1 →
    (∑ i : Fin n, if i.val % 2 = 0 then (d i).val else 0) = (n + 1) / 2 ∧
    (∑ i : Fin n, if i.val % 2 = 1 then (d i).val else 0) = n / 2)

noncomputable def BeluhovPositiveKernel.upsilon (n : ℕ) :
    Submodule BeluhovPositiveKernel.K (MvPolynomial (Fin n) BeluhovPositiveKernel.K) :=
  Submodule.span BeluhovPositiveKernel.K
    (Set.range fun d : {d : BeluhovPositiveKernel.Exp n // BeluhovPositiveKernel.admissible d} =>
      monomial (Finsupp.equivFunOnFinite.symm (fun i => (d.val i).val)) (1 : BeluhovPositiveKernel.K))

noncomputable def BeluhovPositiveKernel.x (n i : ℕ) :
    MvPolynomial (Fin n) BeluhovPositiveKernel.K :=
  if h : i < n then X ⟨i, h⟩ else 0

noncomputable def BeluhovPositiveKernel.quadratic (t : BeluhovPositiveKernel.GRType) :
    MvPolynomial (Fin (BeluhovPositiveKernel.order t)) BeluhovPositiveKernel.K :=
  let n := BeluhovPositiveKernel.order t
  let x := BeluhovPositiveKernel.x n
  C (BeluhovPositiveKernel.parameter 0) * x t.n₁ * x (t.n₂ + t.n₃) +
  C (BeluhovPositiveKernel.parameter 1) * x t.n₂ * x (t.n₃ + t.n₁) +
  C (BeluhovPositiveKernel.parameter 2) * x t.n₃ * x (t.n₁ + t.n₂)

noncomputable def BeluhovPositiveKernel.substitution (t : BeluhovPositiveKernel.GRType)
    (i : Fin (BeluhovPositiveKernel.order t)) :
    MvPolynomial (Fin (BeluhovPositiveKernel.order t)) BeluhovPositiveKernel.K :=
  if h : i.val + 1 < BeluhovPositiveKernel.order t then
    BeluhovPositiveKernel.x (BeluhovPositiveKernel.order t) 0 * X ⟨i.val + 1, h⟩
  else BeluhovPositiveKernel.quadratic t

noncomputable def BeluhovPositiveKernel.phi (t : BeluhovPositiveKernel.GRType) :
    MvPolynomial (Fin (BeluhovPositiveKernel.order t)) BeluhovPositiveKernel.K
      →ₗ[BeluhovPositiveKernel.K]
    MvPolynomial (Fin (BeluhovPositiveKernel.order t)) BeluhovPositiveKernel.K :=
  LinearMap.mulLeft BeluhovPositiveKernel.K
      (BeluhovPositiveKernel.x (BeluhovPositiveKernel.order t) 0 ^
        (BeluhovPositiveKernel.order t - 2) * BeluhovPositiveKernel.quadratic t) -
    (aeval (BeluhovPositiveKernel.substitution t)).toLinearMap

/-- The kernel of the homogenized map on the gauge-constrained subspace. -/
noncomputable def BeluhovPositiveKernel.omega (t : BeluhovPositiveKernel.GRType) :
    Submodule BeluhovPositiveKernel.K
      (MvPolynomial (Fin (BeluhovPositiveKernel.order t)) BeluhovPositiveKernel.K) :=
  BeluhovPositiveKernel.upsilon (BeluhovPositiveKernel.order t) ⊓
    LinearMap.ker (BeluhovPositiveKernel.phi t)

abbrev BeluhovPositiveKernel.IntegralPolynomial (n : ℕ) :=
  MvPolynomial (Fin n) (MvPolynomial (Fin 3) ℤ)

/-- The coefficient inclusion from the joint integer polynomial ring to K[x]. -/
noncomputable def BeluhovPositiveKernel.embed {n : ℕ} :
    BeluhovPositiveKernel.IntegralPolynomial n →+*
      MvPolynomial (Fin n) BeluhovPositiveKernel.K :=
  MvPolynomial.map ((algebraMap BeluhovPositiveKernel.Parameters BeluhovPositiveKernel.K).comp
    (MvPolynomial.map (Int.castRingHom ℚ)))

/-- Positivity of every coefficient on the support in the two sets of variables. -/
def BeluhovPositiveKernel.positive {n : ℕ} (P : BeluhovPositiveKernel.IntegralPolynomial n) :
    Prop :=
  ∀ (dx : Fin n →₀ ℕ) (dα : Fin 3 →₀ ℕ),
    let coeffX := AddMonoidAlgebra.toFinsupp P dx
    let c : ℤ := AddMonoidAlgebra.toFinsupp coeffX dα
    c ≠ 0 → 0 < c

/-- Beluhov, arXiv:2602.24239v2, Conjecture 4(b), p. 24. -/
def wishpool_target_prop : Prop :=
  ∀ t : BeluhovPositiveKernel.GRType, BeluhovPositiveKernel.proper t →
    ∃ m : ℕ,
      ∃ b : Module.Basis (Fin m) BeluhovPositiveKernel.K (BeluhovPositiveKernel.omega t),
        ∀ i : Fin m,
          ∃ P : BeluhovPositiveKernel.IntegralPolynomial (BeluhovPositiveKernel.order t),
            BeluhovPositiveKernel.positive P ∧
              BeluhovPositiveKernel.embed P =
                (b i : MvPolynomial (Fin (BeluhovPositiveKernel.order t)) BeluhovPositiveKernel.K)

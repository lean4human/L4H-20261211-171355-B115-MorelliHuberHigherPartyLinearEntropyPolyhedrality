import Mathlib

def wishpool_target_prop : Prop := (
∀ n : ℕ, 4 ≤ n →
  let Subsystem := {S : Finset (Fin n) // S.Nonempty}
  let EntropyVector := Subsystem → ℝ
  let Basis := fun d : Fin n → ℕ => (i : Fin n) → Fin (d i)
  let SubsystemBasis := fun (d : Fin n → ℕ) (S : Finset (Fin n)) =>
    (i : {i : Fin n // i ∈ S}) → Fin (d i.val)
  let isDensity := fun (d : Fin n → ℕ) (ρ : Matrix (Basis d) (Basis d) ℂ) =>
    (∀ x y : Basis d, ρ y x = star (ρ x y)) ∧
    (∀ v : Basis d → ℂ,
      0 ≤ Complex.re (Finset.sum Finset.univ (fun x : Basis d =>
        Finset.sum Finset.univ (fun y : Basis d => star (v x) * ρ x y * v y)))) ∧
    Matrix.trace ρ = 1
  let partialTrace := fun (d : Fin n → ℕ) (ρ : Matrix (Basis d) (Basis d) ℂ)
      (S : Finset (Fin n)) =>
    let ComplementBasis := (i : {i : Fin n // i ∉ S}) → Fin (d i.val)
    let combine : SubsystemBasis d S → ComplementBasis → Basis d :=
      fun a c i => if h : i ∈ S then a ⟨i, h⟩ else c ⟨i, h⟩
    show Matrix (SubsystemBasis d S) (SubsystemBasis d S) ℂ from
      fun a b => Finset.sum Finset.univ (fun c : ComplementBasis => ρ (combine a c) (combine b c))
  let marginalPurity := fun (d : Fin n → ℕ) (ρ : Matrix (Basis d) (Basis d) ℂ)
      (S : Finset (Fin n)) =>
    let σ : Matrix (SubsystemBasis d S) (SubsystemBasis d S) ℂ := partialTrace d ρ S
    Complex.re (Matrix.trace (σ * σ))
  let entropySet : Set EntropyVector :=
    {v | ∃ (d : Fin n → ℕ) (ρ : Matrix (Basis d) (Basis d) ℂ),
      (∀ i : Fin n, 0 < d i) ∧ isDensity d ρ ∧
      ∀ S : Subsystem, v S = 1 - marginalPurity d ρ S.val}
  let entropyHull := convexHull ℝ (closure entropySet)
  ∃ vertices : Finset EntropyVector,
    entropyHull = convexHull ℝ (vertices : Set EntropyVector)

)

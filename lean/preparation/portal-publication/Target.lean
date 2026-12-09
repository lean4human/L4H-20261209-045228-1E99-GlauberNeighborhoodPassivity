import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Matrix.Mul

open scoped BigOperators

/-- A symmetric, loopless neighbourhood with the same positive degree at every state. -/
def glauberRegularNeighborhood {N : ℕ} (n : ℕ)
    (A : Fin N → Fin N → Prop) [DecidableRel A] : Prop :=
  1 ≤ n ∧
  (∀ i j, A i j → A j i) ∧
  (∀ i, ¬ A i i) ∧
  (∀ j, (Finset.univ.filter (fun i => A i j)).card = n)

/-- The Gibbs distribution at inverse temperature b. -/
noncomputable def glauberGibbs {N : ℕ} (E : Fin N → ℝ) (b : ℝ) :
    Fin N → ℝ :=
  fun i => Real.exp (-b * E i) / ∑ j, Real.exp (-b * E j)

/-- Jump weight from j to i with uniform proposals and Glauber acceptance. -/
noncomputable def glauberJumpWeight {N : ℕ} (n : ℕ)
    (A : Fin N → Fin N → Prop) [DecidableRel A] (E : Fin N → ℝ) (b : ℝ) :
    Matrix (Fin N) (Fin N) ℝ :=
  Matrix.of fun i j =>
    if A i j then
      glauberGibbs E b i / ((n : ℝ) * (glauberGibbs E b i + glauberGibbs E b j))
    else 0

/-- The diagonal retains the probability of staying at the source state j. -/
noncomputable def glauberTransition {N : ℕ} (n : ℕ)
    (A : Fin N → Fin N → Prop) [DecidableRel A] (E : Fin N → ℝ) (b : ℝ) :
    Matrix (Fin N) (Fin N) ℝ :=
  Matrix.of fun i j =>
    if i = j then 1 - ∑ l, glauberJumpWeight n A E b l j
    else glauberJumpWeight n A E b i j

/-- A probability distribution at each step, with a Gibbs start and Glauber updates. -/
def isThermalGlauberRun {N : ℕ} (n : ℕ)
    (A : Fin N → Fin N → Prop) [DecidableRel A]
    (E : Fin N → ℝ) (β : ℕ → ℝ) (p : ℕ → Fin N → ℝ) : Prop :=
  (∀ t, (∀ i, 0 ≤ p t i) ∧ ∑ i, p t i = 1) ∧
  p 0 = glauberGibbs E (β 0) ∧
  (∀ t, p (t + 1) = (glauberTransition n A E (β (t + 1))).mulVec (p t))

/-- Equation (41) uses the populations at k and the Gibbs weights at k + 1. -/
noncomputable def glauberNeighborhoodPassivity {N : ℕ}
    (A : Fin N → Fin N → Prop) [DecidableRel A]
    (E : Fin N → ℝ) (β : ℕ → ℝ) (p : ℕ → Fin N → ℝ)
    (k : ℕ) (i : Fin N) : ℝ :=
  ∑ j ∈ Finset.univ.filter (fun j => A i j),
    (glauberGibbs E (β (k + 1)) i - glauberGibbs E (β (k + 1)) j) /
      (glauberGibbs E (β (k + 1)) i + glauberGibbs E (β (k + 1)) j) * (p k i - p k j)

/-- Preservation expectation in §IV.B of arXiv:2311.10424v1 on the scoped graph class. -/
def wishpool_target_prop : Prop :=
  ∀ (N n : ℕ) (A : Fin N → Fin N → Prop) [DecidableRel A]
    (E : Fin N → ℝ) (β : ℕ → ℝ) (p : ℕ → Fin N → ℝ),
    glauberRegularNeighborhood n A → (SimpleGraph.fromRel A).Connected →
    Function.Injective E → StrictMono β → 0 < β 0 → isThermalGlauberRun n A E β p →
    ∀ (k : ℕ) (i : Fin N), 0 ≤ glauberNeighborhoodPassivity A E β p k i

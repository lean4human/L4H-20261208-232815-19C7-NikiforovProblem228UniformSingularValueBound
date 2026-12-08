import Mathlib.Analysis.InnerProductSpace.SingularValues
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix

/-- The paper uses one-based singular value indices. -/
noncomputable def nikiforovGraphSingularValue (k : ℕ) {n : ℕ}
    (G : SimpleGraph (Fin n)) : ℝ := by
  letI : DecidableRel G.Adj := Classical.decRel _
  exact (Matrix.toEuclideanLin (G.adjMatrix ℝ)).singularValues (k - 1)

/-- The supremum of the normalized kth singular value over graphs of all orders at least k. -/
noncomputable def nikiforovCStar (k : ℕ) : ℝ :=
  sSup {r : ℝ | ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
    k ≤ n ∧ r = nikiforovGraphSingularValue k G / (n : ℝ)}

/-- Problem 2.28 in Nikiforov's "Extrema of graph eigenvalues". -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ k : ℕ, 3 ≤ k →
    1 / (2 * Real.sqrt ((k : ℝ) + C)) < nikiforovCStar k

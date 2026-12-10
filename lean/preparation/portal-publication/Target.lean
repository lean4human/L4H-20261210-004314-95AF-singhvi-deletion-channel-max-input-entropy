import Mathlib

open scoped BigOperators

/-- Count all increasing position masks realizing the shorter binary word. -/
def singhviEmbeddingCount {m n : ℕ} (x : Fin m → Bool) (y : Fin n → Bool) : ℕ :=
  ((List.ofFn y).sublists.filter (fun s => s = List.ofFn x)).length

/-- Shannon entropy of a finite probability law in natural logarithm units. -/
noncomputable def singhviShannonEntropy {ι : Type*} [Fintype ι] (p : ι → ℝ) : ℝ :=
  ∑ i, Real.negMulLog (p i)

/-- Exact maxima and equality cases for the binary channels with two errors. -/
def wishpool_target_prop : Prop :=
  let deletionPosterior := (fun {m : ℕ} (y : Fin m → Bool) (x : Fin (m + 2) → Bool) => (singhviEmbeddingCount y x : ℝ) / ∑ x' : Fin (m + 2) → Bool, (singhviEmbeddingCount y x' : ℝ));
  let insertionPosterior := (fun {m : ℕ} (y : Fin (m + 2) → Bool) (x : Fin m → Bool) => (singhviEmbeddingCount x y : ℝ) / ∑ x' : Fin m → Bool, (singhviEmbeddingCount x' y : ℝ));
  (∀ m : ℕ, 1 ≤ m → ∀ y : Fin m → Bool,
      (singhviShannonEntropy (deletionPosterior y) / Real.log 2) ≤ (singhviShannonEntropy (deletionPosterior ((fun i : Fin m => decide (i.val % 2 = 1)))) / Real.log 2) ∧
      ((singhviShannonEntropy (deletionPosterior y) / Real.log 2) = (singhviShannonEntropy (deletionPosterior ((fun i : Fin m => decide (i.val % 2 = 1)))) / Real.log 2) ↔
        y = (fun i : Fin m => decide (i.val % 2 = 1)) ∨ y = fun i => !(fun i : Fin m => decide (i.val % 2 = 1)) i)) ∧
  (∀ m : ℕ, 1 ≤ m → (singhviShannonEntropy (deletionPosterior ((fun i : Fin m => decide (i.val % 2 = 1)))) / Real.log 2) =
      Real.logb 2 (4 * (m + 2).choose 2) -
        (4 * (m : ℝ) ^ 2 + 3 * m * Real.logb 2 3 + (m + 1) * Real.logb 2 (m + 1)) /
          (4 * (m + 2).choose 2)) ∧
  (∀ m : ℕ, 3 ≤ m → ∀ y : Fin (m + 2) → Bool,
      (singhviShannonEntropy (insertionPosterior y) / Real.log 2) ≤ (singhviShannonEntropy (insertionPosterior ((fun i : Fin (m + 2) => decide (i.val % 2 = 1)))) / Real.log 2) ∧
      ((singhviShannonEntropy (insertionPosterior y) / Real.log 2) = (singhviShannonEntropy (insertionPosterior ((fun i : Fin (m + 2) => decide (i.val % 2 = 1)))) / Real.log 2) ↔
        y = (fun i : Fin (m + 2) => decide (i.val % 2 = 1)) ∨ y = fun i => !(fun i : Fin (m + 2) => decide (i.val % 2 = 1)) i)) ∧
  (∀ m : ℕ, 3 ≤ m → (singhviShannonEntropy (insertionPosterior ((fun i : Fin (m + 2) => decide (i.val % 2 = 1)))) / Real.log 2) =
      Real.logb 2 ((m + 2).choose 2) - (m + 1) * Real.logb 2 (m + 1) / (m + 2).choose 2) ∧
  (∀ y : Fin 2 → Bool, (singhviShannonEntropy (insertionPosterior (m := 0) y) / Real.log 2) = 0) ∧
  (∀ y : Fin 3 → Bool,
      (singhviShannonEntropy (insertionPosterior (m := 1) y) / Real.log 2) ≤ (singhviShannonEntropy (insertionPosterior ((fun i : Fin 3 => decide (i.val % 2 = 1)))) / Real.log 2) ∧
      ((singhviShannonEntropy (insertionPosterior (m := 1) y) / Real.log 2) = (singhviShannonEntropy (insertionPosterior ((fun i : Fin 3 => decide (i.val % 2 = 1)))) / Real.log 2) ↔ ∃ i j, y i ≠ y j)) ∧
  (∀ y : Fin 4 → Bool,
      (singhviShannonEntropy (insertionPosterior (m := 2) y) / Real.log 2) ≤ (singhviShannonEntropy (insertionPosterior (m := 2) ![false, true, true, false]) / Real.log 2) ∧
      ((singhviShannonEntropy (insertionPosterior (m := 2) y) / Real.log 2) = (singhviShannonEntropy (insertionPosterior (m := 2) ![false, true, true, false]) / Real.log 2) ↔
        y = ![false, true, true, false] ∨ y = ![true, false, false, true]))

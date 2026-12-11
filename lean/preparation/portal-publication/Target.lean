import Mathlib

def wishpool_target_prop : Prop :=
  let orientable := fun (n : ℕ) (M : Matroid (Fin n)) =>
    ∃ (rank : ℕ) (chi : (Fin rank → Fin n) → ℤ),
      (∀ tuple, chi tuple = -1 ∨ chi tuple = 0 ∨ chi tuple = 1) ∧
      (∃ tuple, chi tuple ≠ 0) ∧
      (∀ tuple (i j : Fin rank), i ≠ j →
        chi (tuple ∘ Equiv.swap i j) = -(chi tuple)) ∧
      (∀ tuple, chi tuple ≠ 0 ↔ Function.Injective tuple ∧ M.IsBase (Set.range tuple)) ∧
      (∀ (k : ℕ), k + 2 = rank →
        ∀ (initial : Fin k → Fin n) (a b c d : Fin n),
          let bracket := fun (e f : Fin n) =>
            chi (fun index =>
              if inside : index.val < k then initial ⟨index.val, inside⟩
              else if index.val = k then e else f)
          let x := bracket a b * bracket c d
          let y := -(bracket a c * bracket b d)
          let z := bracket a d * bracket b c
          (x = 0 ∧ y = 0 ∧ z = 0) ∨
            ((x = 1 ∨ y = 1 ∨ z = 1) ∧ (x = -1 ∨ y = -1 ∨ z = -1)))
  let hasCharacteristic := fun (n : ℕ) (M : Matroid (Fin n)) (q : ℕ) =>
    ∃ (K : Type) (field : Field K),
      letI : Field K := field
      ringChar K = q ∧
        ∃ v : Fin n → (Fin n → K),
          ∀ I : Set (Fin n), M.Indep I ↔ LinearIndepOn K v I
  let occurs := fun (primes : List ℕ) =>
    ∃ (n : ℕ) (M : Matroid (Fin n)),
      M.E = Set.univ ∧ orientable n M ∧
        ∀ q : ℕ, hasCharacteristic n M q ↔ q ∈ primes
  ∃ classify : List ℕ → Bool,
    Computable classify ∧
      ∀ primes : List ℕ, (∀ p ∈ primes, Nat.Prime p) →
        (classify primes = true ↔ occurs primes)

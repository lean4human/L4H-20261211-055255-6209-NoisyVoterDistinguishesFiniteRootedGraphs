import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let centeredStar : (n : ℕ) → SimpleGraph (Fin n) → Fin n → Prop :=
    fun n G u =>
      ∀ a b : Fin n, G.Adj a b ↔
        (a = u ∧ b ≠ u) ∨ (b = u ∧ a ≠ u)
  let rootedIso : (n m : ℕ) → SimpleGraph (Fin n) →
      SimpleGraph (Fin m) → Fin n → Fin m → Prop :=
    fun n m G H u v =>
      ∃ e : Fin n ≃ Fin m, e u = v ∧
        (∀ a b : Fin n, G.Adj a b ↔ H.Adj (e a) (e b))
  let siteProbability : (n : ℕ) → SimpleGraph (Fin n) → ℝ →
      (Fin n → Bool) → Fin n → Bool → ℝ :=
    fun n G ε x v b =>
      ε / 2 + (1 - ε) *
        (((Finset.univ.filter (fun w : Fin n => G.Adj v w ∧ x w = b)).card : ℝ) /
          ((Finset.univ.filter (fun w : Fin n => G.Adj v w)).card : ℝ))
  let prefixProbability : (n : ℕ) → SimpleGraph (Fin n) →
      Fin n → ℝ → (t : ℕ) → ((Fin (t + 1) → Bool) → Bool) → Bool → ℝ :=
    fun n G u ε t decide label =>
      (Finset.univ : Finset (Fin (t + 1) → Fin n → Bool)).sum
        (fun x =>
          if decide (fun i => x i u) = label then
            (1 / 2 : ℝ) ^ n *
              (Finset.univ : Finset (Fin t)).prod (fun i =>
                (Finset.univ : Finset (Fin n)).prod (fun v =>
                  siteProbability n G ε (x i.castSucc) v (x i.succ v)))
          else 0)
  exact
    ∀ (n m : ℕ) (G : SimpleGraph (Fin n)) (H : SimpleGraph (Fin m))
      (u : Fin n) (v : Fin m) (ε : ℝ),
      G.Connected →
      H.Connected →
      (∀ a : Fin n, ∃ b : Fin n, G.Adj a b) →
      (∀ a : Fin m, ∃ b : Fin m, H.Adj a b) →
      0 < ε → ε < 1 →
      ¬ rootedIso n m G H u v →
      ¬ (centeredStar n G u ∧ centeredStar m H v) →
      ∃ decide : (t : ℕ) → (Fin (t + 1) → Bool) → Bool,
        ∀ δ : ℝ, 0 < δ →
          ∃ N : ℕ, ∀ t : ℕ, N ≤ t →
            1 - δ < prefixProbability n G u ε t (decide t) true ∧
            1 - δ < prefixProbability m H v ε t (decide t) false

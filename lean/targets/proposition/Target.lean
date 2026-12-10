import Mathlib

open Matrix

def LuSunZhangBetaInvertibleS3.Q {N : ℕ} (v : Fin 2 ⊕ Fin 2 → ZMod N) : ZMod N :=
  v (Sum.inl 0) * v (Sum.inr 0) + v (Sum.inl 1) * v (Sum.inr 1)

def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 0 < N → 3 ∣ N →
    ¬ ∃ ρ : Equiv.Perm (Fin 3) →* GL (Fin 2 ⊕ Fin 2) (ZMod N),
      (∀ g v, LuSunZhangBetaInvertibleS3.Q
        ((ρ g : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) (ZMod N)) *ᵥ v) =
          LuSunZhangBetaInvertibleS3.Q v) ∧
      ∀ g, g ≠ 1 →
        IsUnit (Matrix.toBlocks₁₂ (ρ g : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) (ZMod N))).det

import SphericalLunes.Basic
import SphericalLunes.Neumann
import SphericalLunes.DirichletCertificates
import SphericalLunes.DimensionBreak

/-!
Master assembly theorems uniting the three main formal components:
1. Continuous-angle Dirichlet secant/lower-bound certificates for `d = 2..15`.
2. Exact dimension break at `k = d` for `d = 16..31` (and rational tail certificates for `d ≥ 32`).
3. Universal Neumann factor-pairing and linear-weight summation for all `d ≥ 2`, `n ≥ 0`.
-/
namespace SphericalLunes

theorem dirichlet_master_d2 (k : Rat) :
    (k + 1) * (k + 2) - k * (k + 1) = 2 * (k + 1) :=
  d2_exact_identity k

theorem dirichlet_master_d3_15 (d : Nat) (hd1 : 3 ≤ d) (hd2 : d ≤ 15)
    (k : Nat) (hk : 1 ≤ k) (yA yB : Rat)
    (hyA : 0 ≤ yA) (hyB : 0 ≤ yB)
    (hA : yA * yA = polyEvalInt (polyAInt d (loPair d).1 (loPair d).2) ((k : Rat) - 1))
    (hB : yB * yB = polyEvalInt (polyBInt d (loPair d).2) ((k : Rat) - 1)) :
    yB + polyEvalInt (polyCInt d (loPair d).1 (loPair d).2) ((k : Rat) - 1) ≤ yA :=
  dirichlet_secant_certified_d3_15 d hd1 hd2 k hk yA yB hyA hyB hA hB

theorem dimension_break_master (d : Nat) (hd1 : 16 ≤ d) (hd2 : d ≤ 31) :
    checkBreakDim d = true :=
  break_cert_all_16_31 d hd1 hd2

theorem neumann_master (d n : Nat) (hd : 2 ≤ d) :
    sumToNat (fun k => binom (k + d - 2) (d - 2) * (n - k)) n = binom (n + d - 1) d ∧
    (n * (n + d - 1)) ^ d ≤ (fact d * binom (n + d - 1) d) ^ 2 :=
  ⟨neumann_S_eq_binom d n hd, neumann_factor_pairing_bound n d (by omega)⟩

end SphericalLunes

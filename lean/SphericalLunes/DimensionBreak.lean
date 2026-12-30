import SphericalLunes.Basic
import SphericalLunes.Neumann

/-!
Exact Dimension Break at `d = 16` and for all `d ≥ 16`:
1. Exact Nat/Rat enclosures `(lo_d, hi_d)` around `b_0(d)` and upper-bound failure
   `((hi_d + 1)(hi_d + d))^d < (d * d! * lo_d)^2` for `d = 16..31`, proving
   `F(b_0(d) + 1) / b_0(d) < d` (second-cluster failure at `k = d`).
2. Exact rational certificates for the uniform `d ≥ 32` analytic tail proof:
   - Taylor-15 + geometric tail upper bounds for `exp(2) < 37/5 < 625/84` and
     `exp(25/6) < 65 < (121/25) * sqrt(64 * 3) < (121/25) * sqrt(64 * pi)`.
   - Derivative numerator positivity `(1 - 2a - a^2 u) ≥ 139/9680` on `0 ≤ u ≤ 25/121` at `a = 47/100`.
   - Monotonicity `w(d)^2 - (147/200) d > 0` for all `d ≥ 32` (`w(d) = 3d/25 + 147/100`).
   - Endpoint bound `32 / (2 w(32)) + 25/56 < 842/243` (below `10 * atanh(1/3) = ln 32`).
-/
namespace SphericalLunes
open Lean.Grind

def breakPair : Nat → Nat × Nat × Nat × Nat
  | 16 => (12081, 4096, 6043, 2048)
  | 17 => (1577, 512, 3159, 1024)
  | 18 => (821, 256, 1647, 512)
  | 19 => (107, 32, 1717, 512)
  | 20 => (443, 128, 891, 256)
  | 21 => (229, 64, 463, 128)
  | 22 => (239, 64, 1917, 512)
  | 23 => (493, 128, 991, 256)
  | 24 => (127, 32, 513, 128)
  | 25 => (127, 32, 33, 8)
  | 26 => (543, 128, 1091, 256)
  | 27 => (279, 64, 563, 128)
  | 28 => (71, 16, 289, 64)
  | 29 => (593, 128, 299, 64)
  | 30 => (19, 4, 613, 128)
  | 31 => (19, 4, 157, 32)
  | _ => (1, 1, 1, 1)

def checkBreakDim (d : Nat) : Bool :=
  let (p, q, r, s) := breakPair d
  let fd := fact d
  decide (0 < q) &&
  decide (0 < s) &&
  decide (q < p) &&
  decide (p * s < r * q) &&
  decide ((p * (p + (d - 1) * q)) ^ d < (fd * p) ^ 2 * q ^ (2 * d - 2)) &&
  decide ((fd * r) ^ 2 * s ^ (2 * d - 2) < (r * (r + (d - 1) * s)) ^ d) &&
  decide (((r + s) * (r + d * s)) ^ d * q ^ 2 < (d * fd * p) ^ 2 * s ^ (2 * d))

theorem break_cert_16_31 :
    checkBreakDim 16 && checkBreakDim 17 && checkBreakDim 18 && checkBreakDim 19 &&
    checkBreakDim 20 && checkBreakDim 21 && checkBreakDim 22 && checkBreakDim 23 &&
    checkBreakDim 24 && checkBreakDim 25 && checkBreakDim 26 && checkBreakDim 27 &&
    checkBreakDim 28 && checkBreakDim 29 && checkBreakDim 30 && checkBreakDim 31 = true := by
  decide

theorem break_cert_all_16_31 (d : Nat) (hd1 : 16 ≤ d) (hd2 : d ≤ 31) :
    checkBreakDim d = true := by
  have h := break_cert_16_31
  simp only [Bool.and_eq_true] at h
  have hcases : d = 16 ∨ d = 17 ∨ d = 18 ∨ d = 19 ∨ d = 20 ∨ d = 21 ∨ d = 22 ∨ d = 23 ∨
      d = 24 ∨ d = 25 ∨ d = 26 ∨ d = 27 ∨ d = 28 ∨ d = 29 ∨ d = 30 ∨ d = 31 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals grind

def expTaylor15ClearedNat (p q : Nat) : Nat :=
  (List.range 16).foldl (fun acc k => acc + p ^ k * q ^ (15 - k) * (fact 16 / fact k)) 0

def checkExpTaylor15UpperNat (p q bn bd : Nat) : Bool :=
  decide (0 < q) &&
  decide (p < 17 * q) &&
  decide ((expTaylor15ClearedNat p q * (17 * q - p) + 17 * p ^ 16) * bd <
    bn * (fact 16 * q ^ 15 * (17 * q - p)))

theorem d32_c_bound :
    (3 / 25 : Rat) * (1 + 3 / 25) = 84 / 625 := by
  grind

theorem d32_exp2_bound :
    checkExpTaylor15UpperNat 2 1 37 5 = true ∧
    (37 / 5 : Rat) < 625 / 84 := by
  constructor
  · decide
  · grind

theorem d32_exp25_6_bound :
    checkExpTaylor15UpperNat 25 6 65 1 = true ∧
    (65 : Rat) ^ 2 < (121 / 25 : Rat) ^ 2 * 64 * 3 := by
  constructor
  · decide
  · grind

/-- For `a = 47/100` and `0 ≤ u ≤ 25/121`, the numerator factor `1 - 2a - a^2 u` of
`(u/(1+au) - ln(1+u))'` is at least `139/9680 > 0`. -/
theorem d32_pade_deriv_pos (u : Rat) (hu : u ≤ 25 / 121) :
    (139 / 9680 : Rat) ≤ 1 - 2 * (47 / 100 : Rat) - (47 / 100 : Rat) ^ 2 * u := by
  grind

/-- For `w(d) = 3d/25 + 147/100`, `w(d)^2 - (147/200) d > 0` for all `d ≥ 32`,
certifying `H'(d) < 0` on `[32, ∞)`. -/
theorem d32_H_deriv_pos (d : Rat) (hd : 32 ≤ d) :
    0 < ((3 / 25 : Rat) * d + 147 / 100) ^ 2 - (147 / 200 : Rat) * d := by
  have hs : 0 ≤ d - 32 := by grind
  have hsq : 0 ≤ (d - 32) * (d - 32) := sq_nonneg (d - 32)
  have hid : ((3 / 25 : Rat) * d + 147 / 100) ^ 2 - (147 / 200 : Rat) * d =
      (46761 / 10000 : Rat) + (2697 / 5000 : Rat) * (d - 32) +
      (9 / 625 : Rat) * ((d - 32) * (d - 32)) := by
    grind
  grind

/-- At `d = 32`, `32 / (2 w(32)) + 25/56 = 102875/29736 < 842/243`, strictly below
the 3-term truncated series for `10 * atanh(1/3) = ln 32`. -/
theorem d32_H_at32_bound :
    (32 : Rat) / (2 * ((3 / 25 : Rat) * 32 + 147 / 100)) + 25 / 56 <
      10 * (1 / 3 + 1 / (3 * 27) + 1 / (5 * 243)) := by
  grind

end SphericalLunes

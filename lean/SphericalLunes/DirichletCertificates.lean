import SphericalLunes.Basic
import SphericalLunes.Neumann

/-!
Exact rational certificates for Continuous-Angle Dirichlet Pólya across dimensions `d = 2..15`.
Each dyadic rational lower bound `lo d = p / q` is represented by `(p, q)` and all polynomial
identities are cleared by `q` into pure `List Int` polynomials so `decide` runs in milliseconds
in the Lean 4 kernel without `Rat.gcd` overhead, while proving the exact `Rat` inequalities!
-/
namespace SphericalLunes
open Lean.Grind

def loPair : Nat → Nat × Nat
  | 3 => (9, 8)
  | 4 => (5, 4)
  | 5 => (11, 8)
  | 6 => (25, 16)
  | 7 => (27, 16)
  | 8 => (59, 32)
  | 9 => (2, 1)
  | 10 => (17, 8)
  | 11 => (145, 64)
  | 12 => (77, 32)
  | 13 => (163, 64)
  | 14 => (343, 128)
  | 15 => (721, 256)
  | _ => (1, 1)

def loDirichlet (d : Nat) : Rat :=
  let (p, q) := loPair d
  (p : Rat) / (q : Rat)

/-- Cleared `q^(2d) * A(x)` as an integer polynomial. -/
def polyAInt (d : Nat) (p q : Nat) : List Int :=
  polyPowInt (polyMulInt [((q + p : Nat) : Int), (q : Int)] [((p + d * q : Nat) : Int), (q : Int)]) d

/-- Cleared `q^(2d) * B(x)` as an integer polynomial. -/
def polyBInt (d : Nat) (q : Nat) : List Int :=
  polyScaleInt (((q ^ (2 * d) : Nat) : Int)) (polyPowInt (polyMulInt [1, 1] [(d : Int), 1]) d)

def prodLinearShiftInt : Nat → Nat → List Int
  | _, 0 => [1]
  | start, count + 1 => polyMulInt [(start : Int), 1] (prodLinearShiftInt (start + 1) count)

/-- Cleared `q^d * C(x)` as an integer polynomial. -/
def polyCInt (d : Nat) (p q : Nat) : List Int :=
  polyScaleInt (((d * p * q ^ (d - 1) : Nat) : Int)) (prodLinearShiftInt 2 (d - 1))

def dirichletPolyPInt (d : Nat) (p q : Nat) : List Int :=
  let c := polyCInt d p q
  polySubInt (polySubInt (polyAInt d p q) (polyBInt d q)) (polyMulInt c c)

def dirichletPolyTInt (d : Nat) (p q : Nat) : List Int :=
  let pInt := dirichletPolyPInt d p q
  let c := polyCInt d p q
  polySubInt (polyMulInt pInt pInt) (polyScaleInt 4 (polyMulInt (polyBInt d q) (polyMulInt c c)))

def checkLoBoundNat (d : Nat) : Bool :=
  let (p, q) := loPair d
  decide (0 < q) &&
  decide (q < p) &&
  decide ((p * (p + (d - 1) * q)) ^ d < (fact d * p) ^ 2 * q ^ (2 * d - 2))

def checkDirichletDim (d : Nat) : Bool :=
  let (p, q) := loPair d
  checkLoBoundNat d && allNonnegInt (dirichletPolyPInt d p q) && allNonnegInt (dirichletPolyTInt d p q)

theorem d2_exact_identity (k : Rat) :
    (k + 1) * (k + 2) - k * (k + 1) = 2 * (k + 1) := by
  grind

theorem dirichlet_cert_d3 : checkDirichletDim 3 = true := by decide
theorem dirichlet_cert_d4 : checkDirichletDim 4 = true := by decide
theorem dirichlet_cert_d5 : checkDirichletDim 5 = true := by decide
theorem dirichlet_cert_d6 : checkDirichletDim 6 = true := by decide
theorem dirichlet_cert_d7 : checkDirichletDim 7 = true := by decide
theorem dirichlet_cert_d8 : checkDirichletDim 8 = true := by decide
theorem dirichlet_cert_d9 : checkDirichletDim 9 = true := by decide
theorem dirichlet_cert_d10 : checkDirichletDim 10 = true := by decide
theorem dirichlet_cert_d11 : checkDirichletDim 11 = true := by decide
theorem dirichlet_cert_d12 : checkDirichletDim 12 = true := by decide
theorem dirichlet_cert_d13 : checkDirichletDim 13 = true := by decide
theorem dirichlet_cert_d14 : checkDirichletDim 14 = true := by decide
theorem dirichlet_cert_d15 : checkDirichletDim 15 = true := by decide

theorem dirichlet_cert_all_d3_15 (d : Nat) (hd1 : 3 ≤ d) (hd2 : d ≤ 15) :
    checkDirichletDim d = true := by
  have hcases : d = 3 ∨ d = 4 ∨ d = 5 ∨ d = 6 ∨ d = 7 ∨ d = 8 ∨ d = 9 ∨
      d = 10 ∨ d = 11 ∨ d = 12 ∨ d = 13 ∨ d = 14 ∨ d = 15 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact dirichlet_cert_d3
  · exact dirichlet_cert_d4
  · exact dirichlet_cert_d5
  · exact dirichlet_cert_d6
  · exact dirichlet_cert_d7
  · exact dirichlet_cert_d8
  · exact dirichlet_cert_d9
  · exact dirichlet_cert_d10
  · exact dirichlet_cert_d11
  · exact dirichlet_cert_d12
  · exact dirichlet_cert_d13
  · exact dirichlet_cert_d14
  · exact dirichlet_cert_d15

theorem rat_pow_nonneg (a : Rat) (ha : 0 ≤ a) (n : Nat) : 0 ≤ a ^ n := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    rw [Rat.pow_succ]
    exact mul_nonneg ih ha

theorem rat_pow_add (a : Rat) (m n : Nat) : a ^ (m + n) = a ^ m * a ^ n := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    rw [show m + (n + 1) = (m + n) + 1 by omega, Rat.pow_succ, Rat.pow_succ, ih]
    grind

theorem rat_mul_pow (a b : Rat) (n : Nat) : (a * b) ^ n = a ^ n * b ^ n := by
  induction n with
  | zero => simp [Rat.pow_zero]
  | succ n ih =>
    rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_succ, ih]
    grind

theorem int_natCast_eq_rat (n : Nat) : ((n : Int) : Rat) = (n : Rat) := by
  rfl

theorem prodLinearShiftInt_nonneg (start count : Nat) (x : Rat) (hx : 0 ≤ x) :
    0 ≤ polyEvalInt (prodLinearShiftInt start count) x := by
  induction count generalizing start with
  | zero =>
    have : prodLinearShiftInt start 0 = [1] := rfl
    rw [this]
    simp only [polyEvalInt]
    grind
  | succ count ih =>
    simp only [prodLinearShiftInt]
    rw [polyEvalInt_mul]
    have h1 : polyEvalInt [(start : Int), 1] x = (start : Rat) + x := by
      simp only [polyEvalInt]
      rw [int_natCast_eq_rat]
      grind
    have hs : (0 : Rat) ≤ (start : Rat) := by
      have : (0 : Int) ≤ (start : Int) := Int.natCast_nonneg start
      exact_mod_cast this
    rw [h1]
    exact mul_nonneg (by grind) (ih (start + 1))

theorem polyBInt_nonneg (d q : Nat) (x : Rat) (hx : 0 ≤ x) :
    0 ≤ polyEvalInt (polyBInt d q) x := by
  simp only [polyBInt]
  rw [polyEvalInt_scale, polyEvalInt_pow, polyEvalInt_mul]
  have h1 : polyEvalInt [1, 1] x = 1 + x := by simp only [polyEvalInt]; grind
  have h2 : polyEvalInt [(d : Int), 1] x = (d : Rat) + x := by
    simp only [polyEvalInt]
    rw [int_natCast_eq_rat]
    grind
  have hq : (0 : Rat) ≤ ((q ^ (2 * d) : Nat) : Rat) := by
    have : (0 : Int) ≤ ((q ^ (2 * d) : Nat) : Int) := Int.natCast_nonneg _
    exact_mod_cast this
  have hd : (0 : Rat) ≤ (d : Rat) := by
    have : (0 : Int) ≤ (d : Int) := Int.natCast_nonneg _
    exact_mod_cast this
  rw [h1, h2]
  have hbase : 0 ≤ (1 + x) * ((d : Rat) + x) := mul_nonneg (by grind) (by grind)
  exact mul_nonneg hq (rat_pow_nonneg _ hbase d)

theorem polyCInt_nonneg (d p q : Nat) (x : Rat) (hx : 0 ≤ x) :
    0 ≤ polyEvalInt (polyCInt d p q) x := by
  simp only [polyCInt]
  rw [polyEvalInt_scale]
  have hcoeff : (0 : Rat) ≤ ((d * p * q ^ (d - 1) : Nat) : Rat) := by
    have : (0 : Int) ≤ ((d * p * q ^ (d - 1) : Nat) : Int) := Int.natCast_nonneg _
    exact_mod_cast this
  exact mul_nonneg hcoeff (prodLinearShiftInt_nonneg 2 (d - 1) x hx)

theorem nat_sub_one_cast_rat (d : Nat) (hd : 1 ≤ d) : ((d - 1 : Nat) : Rat) = (d : Rat) - 1 := by
  cases d with
  | zero => omega
  | succ d =>
    have hnat : ((d + 1 : Nat) : Rat) = (d : Rat) + 1 := by push_cast; grind
    have hsub : d + 1 - 1 = d := by omega
    rw [hsub, hnat]
    grind

theorem lo_lt_b0_rat (d : Nat) (hd1 : 3 ≤ d) (hd2 : d ≤ 15) :
    1 < loDirichlet d ∧
    (loDirichlet d * (loDirichlet d + (d : Rat) - 1)) ^ d < (((fact d : Nat) : Rat) * loDirichlet d) ^ 2 := by
  have hcert := dirichlet_cert_all_d3_15 d hd1 hd2
  simp only [checkDirichletDim, checkLoBoundNat, Bool.and_eq_true, decide_eq_true_eq] at hcert
  rcases hcert with ⟨⟨⟨⟨hq0, hqp⟩, hnat⟩, _⟩, _⟩
  let p := (loPair d).1
  let q := (loPair d).2
  have hqpos : (0 : Rat) < (q : Rat) := by exact_mod_cast hq0
  have hqpR : (q : Rat) < (p : Rat) := by exact_mod_cast hqp
  have hlo : loDirichlet d = (p : Rat) / (q : Rat) := rfl
  refine ⟨?_, ?_⟩
  · rw [hlo]
    have hqne : (q : Rat) ≠ 0 := by grind
    have hinv : 0 < ((q : Rat))⁻¹ := by
      by_cases hi : 0 < ((q : Rat))⁻¹
      · exact hi
      · have hle : ((q : Rat))⁻¹ ≤ 0 := by grind
        have := mul_nonneg (show 0 ≤ (q : Rat) by grind) (show 0 ≤ -((q : Rat))⁻¹ by grind)
        grind
    have := Lean.Grind.OrderedRing.mul_nonneg (show 0 ≤ (p : Rat) - (q : Rat) by grind) (show 0 ≤ ((q : Rat))⁻¹ by grind)
    grind
  · have hnatR : (((p * (p + (d - 1) * q)) ^ d : Nat) : Rat) <
        (((fact d * p) ^ 2 * q ^ (2 * d - 2) : Nat) : Rat) := by
      exact_mod_cast hnat
    have hqpow_pos : 0 < (q : Rat) ^ (2 * d) := by
      have : ∀ n : Nat, 0 < (q : Rat) ^ n := by
        intro n
        induction n with
        | zero => simp; grind
        | succ n ihn =>
          rw [Rat.pow_succ]
          by_cases h0 : (q : Rat) ^ n * (q : Rat) ≤ 0
          · have := mul_nonneg (show 0 ≤ (q : Rat) ^ n by grind) (show 0 ≤ (q : Rat) by grind)
            have : (q : Rat) ^ n * (q : Rat) = 0 := by grind
            have : (q : Rat) ^ n = 0 ∨ (q : Rat) = 0 := by grind
            grind
          · grind
      exact this (2 * d)
    have hlhs : (loDirichlet d * (loDirichlet d + (d : Rat) - 1)) ^ d * (q : Rat) ^ (2 * d) =
        (((p * (p + (d - 1) * q)) ^ d : Nat) : Rat) := by
      rw [hlo]
      have hqd : (q : Rat) ^ (2 * d) = ((q : Rat) * (q : Rat)) ^ d := by
        have h2d : 2 * d = d + d := by omega
        rw [h2d, rat_pow_add, rat_mul_pow]
      have hinner : ((p : Rat) / (q : Rat) * ((p : Rat) / (q : Rat) + (d : Rat) - 1)) * ((q : Rat) * (q : Rat)) =
          ((p * (p + (d - 1) * q) : Nat) : Rat) := by
        have hdm := nat_sub_one_cast_rat d (by omega)
        push_cast
        rw [hdm]
        have hqne : (q : Rat) ≠ 0 := by grind
        grind
      rw [hqd, ← rat_mul_pow, hinner]
      push_cast
      rfl
    have hrhs : (((fact d : Nat) : Rat) * loDirichlet d) ^ 2 * (q : Rat) ^ (2 * d) =
        (((fact d * p) ^ 2 * q ^ (2 * d - 2) : Nat) : Rat) := by
      rw [hlo]
      have hqne : (q : Rat) ≠ 0 := by grind
      have hpow2d : (q : Rat) ^ (2 * d) = (q : Rat) ^ 2 * (q : Rat) ^ (2 * d - 2) := by
        have h1 : (q : Rat) ^ (2 * d) = (q : Rat) ^ (2 + (2 * d - 2)) := by
          congr 1
          omega
        rw [h1]
        exact rat_pow_add _ _ _
      rw [hpow2d]
      have hmul2 : (((fact d : Nat) : Rat) * ((p : Rat) / (q : Rat))) ^ 2 * ((q : Rat) ^ 2) =
          ((((fact d * p) ^ 2 : Nat) : Rat)) := by
        push_cast
        have hq2 : (q : Rat) ^ 2 = (q : Rat) * (q : Rat) := by simp [Rat.pow_succ]
        grind
      calc
        (((fact d : Nat) : Rat) * ((p : Rat) / (q : Rat))) ^ 2 * ((q : Rat) ^ 2 * (q : Rat) ^ (2 * d - 2))
            = ((((fact d : Nat) : Rat) * ((p : Rat) / (q : Rat))) ^ 2 * (q : Rat) ^ 2) * (q : Rat) ^ (2 * d - 2) := by grind
        _ = (((fact d * p) ^ 2 : Nat) : Rat) * (q : Rat) ^ (2 * d - 2) := by rw [hmul2]
        _ = (((fact d * p) ^ 2 * q ^ (2 * d - 2) : Nat) : Rat) := by push_cast; rfl
    rw [← hlhs, ← hrhs] at hnatR
    by_cases hle : (((fact d : Nat) : Rat) * loDirichlet d) ^ 2 ≤ (loDirichlet d * (loDirichlet d + (d : Rat) - 1)) ^ d
    · have := mul_nonneg (show 0 ≤ (loDirichlet d * (loDirichlet d + (d : Rat) - 1)) ^ d - (((fact d : Nat) : Rat) * loDirichlet d) ^ 2 by grind) (show 0 ≤ (q : Rat) ^ (2 * d) by grind)
      grind
    · grind

theorem dirichlet_secant_certified_d3_15 (d : Nat) (hd1 : 3 ≤ d) (hd2 : d ≤ 15)
    (k : Nat) (hk : 1 ≤ k) (yA yB : Rat)
    (hyA : 0 ≤ yA) (hyB : 0 ≤ yB)
    (hA : yA * yA = polyEvalInt (polyAInt d (loPair d).1 (loPair d).2) ((k : Rat) - 1))
    (hB : yB * yB = polyEvalInt (polyBInt d (loPair d).2) ((k : Rat) - 1)) :
    yB + polyEvalInt (polyCInt d (loPair d).1 (loPair d).2) ((k : Rat) - 1) ≤ yA := by
  have hcert := dirichlet_cert_all_d3_15 d hd1 hd2
  simp only [checkDirichletDim, Bool.and_eq_true] at hcert
  rcases hcert with ⟨⟨_, hP⟩, hT⟩
  have hx : (0 : Rat) ≤ (k : Rat) - 1 := by
    have : (1 : Rat) ≤ (k : Rat) := by exact_mod_cast hk
    grind
  have hPval : 0 ≤ polyEvalInt (dirichletPolyPInt d (loPair d).1 (loPair d).2) ((k : Rat) - 1) :=
    polyEvalInt_nonneg_of_allNonneg _ hP ((k : Rat) - 1) hx
  have hTval : 0 ≤ polyEvalInt (dirichletPolyTInt d (loPair d).1 (loPair d).2) ((k : Rat) - 1) :=
    polyEvalInt_nonneg_of_allNonneg _ hT ((k : Rat) - 1) hx
  simp only [dirichletPolyPInt] at hPval
  rw [polyEvalInt_sub, polyEvalInt_sub, polyEvalInt_mul] at hPval
  simp only [dirichletPolyTInt, dirichletPolyPInt] at hTval
  rw [polyEvalInt_sub, polyEvalInt_mul, polyEvalInt_sub, polyEvalInt_sub, polyEvalInt_mul,
      polyEvalInt_scale, polyEvalInt_mul, polyEvalInt_mul] at hTval
  have hC : 0 ≤ polyEvalInt (polyCInt d (loPair d).1 (loPair d).2) ((k : Rat) - 1) :=
    polyCInt_nonneg d (loPair d).1 (loPair d).2 ((k : Rat) - 1) hx
  exact sqrt_diff_ge_of_polys hyA hyB hC hA hB hPval (by grind)

end SphericalLunes

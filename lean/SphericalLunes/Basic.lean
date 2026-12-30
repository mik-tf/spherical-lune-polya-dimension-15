/-!
Zero-Mathlib prelude over an ordered field `R` (instantiated by `Rat` for exact rational data),
dense rational and integer polynomial algebra with proven evaluation homomorphisms, and the exact
algebraic square-root elimination lemma used to certify Dirichlet Pólya for dimensions `d = 3..15`.
-/
namespace SphericalLunes
open Lean.Grind

class OF (R : Type) extends Field R, LE R, LT R, Std.IsLinearOrder R, OrderedRing R,
  Std.LawfulOrderLT R

instance : OF Rat where

instance (R : Type) [OF R] : NatCast R := Lean.Grind.Semiring.natCast

section
variable {R : Type} [OF R]

theorem sq_nonneg (x : R) : 0 ≤ x * x := by
  by_cases hx : 0 ≤ x
  · exact Lean.Grind.OrderedRing.mul_nonneg hx hx
  · have hnx : 0 ≤ -x := by grind
    have h := Lean.Grind.OrderedRing.mul_nonneg hnx hnx
    grind

theorem mul_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a * b :=
  Lean.Grind.OrderedRing.mul_nonneg ha hb

theorem le_of_sq_le_sq {u v : R} (_hu : 0 ≤ u) (hv : 0 ≤ v) (hsq : u * u ≤ v * v) : u ≤ v := by
  by_cases huv : u ≤ v
  · exact huv
  · have hvu : v < u := by grind
    have hprod : 0 < (u - v) * (u + v) := by
      have h0 := Lean.Grind.OrderedRing.mul_nonneg (show 0 ≤ u - v by grind) (show 0 ≤ u + v by grind)
      by_cases hz : (u - v) * (u + v) = 0
      · have : u - v = 0 ∨ u + v = 0 := by grind
        grind
      · grind
    have : v * v < u * u := by grind
    grind

/-- Algebraic square-root elimination lemma:
if `yA² = a`, `yB² = b`, `0 ≤ yA, yB, b, c`, `0 ≤ a - b - c²`, and `4 b c² ≤ (a - b - c²)²`,
then `yB + c ≤ yA`. -/
theorem sqrt_diff_ge_of_polys {yA yB a b c : R}
    (hyA : 0 ≤ yA) (hyB : 0 ≤ yB) (hc : 0 ≤ c)
    (hA : yA * yA = a) (hB : yB * yB = b)
    (hP : 0 ≤ a - b - c * c)
    (hT : 4 * b * (c * c) ≤ (a - b - c * c) * (a - b - c * c)) :
    yB + c ≤ yA := by
  have h2bc : 0 ≤ 2 * yB * c := by
    have h1 : 0 ≤ 2 * yB := by grind
    exact mul_nonneg h1 hc
  have hsq2bc : (2 * yB * c) * (2 * yB * c) = 4 * b * (c * c) := by
    rw [← hB]
    grind
  have hlin : 2 * yB * c ≤ a - b - c * c := by
    apply le_of_sq_le_sq h2bc hP
    rw [hsq2bc]
    exact hT
  have hsum_sq : (yB + c) * (yB + c) ≤ yA * yA := by
    rw [hA]
    have hexp : (yB + c) * (yB + c) = yB * yB + 2 * yB * c + c * c := by grind
    rw [hexp, hB]
    grind
  exact le_of_sq_le_sq (by grind) hyA hsum_sq

end

/-! ### Dense integer and rational polynomials -/

def polyEval (p : List Rat) (x : Rat) : Rat :=
  match p with
  | [] => 0
  | a :: as => a + x * polyEval as x

def polyEvalInt (p : List Int) (x : Rat) : Rat :=
  match p with
  | [] => 0
  | a :: as => (a : Rat) + x * polyEvalInt as x

def polyAddInt : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a :: as, b :: bs => (a + b) :: polyAddInt as bs

def polySubInt : List Int → List Int → List Int
  | [], q => q.map (fun b => -b)
  | p, [] => p
  | a :: as, b :: bs => (a - b) :: polySubInt as bs

def polyScaleInt (c : Int) : List Int → List Int
  | [] => []
  | a :: as => (c * a) :: polyScaleInt c as

def polyMulInt : List Int → List Int → List Int
  | [], _ => []
  | a :: as, q => polyAddInt (polyScaleInt a q) (0 :: polyMulInt as q)

def polyPowInt (p : List Int) : Nat → List Int
  | 0 => [1]
  | n + 1 => polyMulInt p (polyPowInt p n)

def allNonnegInt : List Int → Bool
  | [] => true
  | a :: as => decide (0 ≤ a) && allNonnegInt as

theorem polyEvalInt_add (p q : List Int) (x : Rat) :
    polyEvalInt (polyAddInt p q) x = polyEvalInt p x + polyEvalInt q x := by
  induction p generalizing q with
  | nil => cases q <;> simp [polyAddInt, polyEvalInt] <;> grind
  | cons a as ih =>
    cases q with
    | nil => simp [polyAddInt, polyEvalInt]; grind
    | cons b bs =>
      simp only [polyAddInt, polyEvalInt]
      rw [ih bs]
      grind

theorem polyEvalInt_neg_map (q : List Int) (x : Rat) :
    polyEvalInt (q.map (fun b => -b)) x = -polyEvalInt q x := by
  induction q with
  | nil => simp [polyEvalInt]
  | cons b bs ih =>
    simp only [List.map_cons, polyEvalInt]
    rw [ih]
    grind

theorem polyEvalInt_sub (p q : List Int) (x : Rat) :
    polyEvalInt (polySubInt p q) x = polyEvalInt p x - polyEvalInt q x := by
  induction p generalizing q with
  | nil =>
    cases q with
    | nil => simp [polySubInt, polyEvalInt]; grind
    | cons b bs =>
      simp only [polySubInt]
      rw [polyEvalInt_neg_map]
      simp [polyEvalInt]
      grind
  | cons a as ih =>
    cases q with
    | nil => simp [polySubInt, polyEvalInt]; grind
    | cons b bs =>
      simp only [polySubInt, polyEvalInt]
      rw [ih bs]
      grind

theorem polyEvalInt_scale (c : Int) (q : List Int) (x : Rat) :
    polyEvalInt (polyScaleInt c q) x = (c : Rat) * polyEvalInt q x := by
  induction q with
  | nil => simp [polyScaleInt, polyEvalInt]
  | cons b bs ih =>
    simp only [polyScaleInt, polyEvalInt]
    rw [ih]
    grind

theorem polyEvalInt_mul (p q : List Int) (x : Rat) :
    polyEvalInt (polyMulInt p q) x = polyEvalInt p x * polyEvalInt q x := by
  induction p with
  | nil => simp [polyMulInt, polyEvalInt]
  | cons a as ih =>
    simp only [polyMulInt]
    rw [polyEvalInt_add, polyEvalInt_scale, polyEvalInt, polyEvalInt, ih]
    grind

theorem polyEvalInt_pow (p : List Int) (n : Nat) (x : Rat) :
    polyEvalInt (polyPowInt p n) x = (polyEvalInt p x) ^ n := by
  induction n with
  | zero => simp [polyPowInt, polyEvalInt]; grind
  | succ n ih =>
    simp only [polyPowInt]
    rw [polyEvalInt_mul, ih]
    grind

theorem polyEvalInt_nonneg_of_allNonneg (p : List Int) (hp : allNonnegInt p = true)
    (x : Rat) (hx : 0 ≤ x) : 0 ≤ polyEvalInt p x := by
  induction p with
  | nil => simp [polyEvalInt]
  | cons a as ih =>
    simp only [allNonnegInt, Bool.and_eq_true, decide_eq_true_eq] at hp
    have htail : 0 ≤ polyEvalInt as x := ih hp.2
    simp only [polyEvalInt]
    have ha : (0 : Rat) ≤ (a : Rat) := by exact_mod_cast hp.1
    have hprod : 0 ≤ x * polyEvalInt as x := mul_nonneg hx htail
    grind

end SphericalLunes

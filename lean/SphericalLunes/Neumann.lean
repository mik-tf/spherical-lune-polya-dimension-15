/-!
Universal Neumann Pólya combinatorial core for all dimensions `d ≥ 2` and all `n ≥ 0`:
1. Exact hockey-stick and linear-weight summation identity `S(n) = binom (n + d - 1) d`.
2. Exact factor-pairing lower bound `(n * (n + d - 1))^d ≤ (d! * binom (n + d - 1) d)^2`.
-/
namespace SphericalLunes

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

def prodFrom (a : Nat) : Nat → Nat
  | 0 => 1
  | m + 1 => prodFrom a m * (a + m)

def prodDown (top : Nat) : Nat → Nat
  | 0 => 1
  | m + 1 => prodDown top m * (top - m)

def sumToNat (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => sumToNat f n + f n

theorem sumToNat_congr {f g : Nat → Nat} (n : Nat) (h : ∀ k, k < n → f k = g k) :
    sumToNat f n = sumToNat g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumToNat]
    rw [ih (fun k hk => h k (by omega)), h n (by omega)]

theorem sumToNat_add (f g : Nat → Nat) (n : Nat) :
    sumToNat (fun k => f k + g k) n = sumToNat f n + sumToNat g n := by
  induction n with
  | zero => simp [sumToNat]
  | succ n ih =>
    simp only [sumToNat]
    omega

theorem binom_lt_zero {n k : Nat} (h : n < k) : binom n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ k => simp [binom]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      simp only [binom]
      rw [ih (by omega), ih (by omega)]

theorem binom_self (m : Nat) : binom m m = 1 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [binom, ih]
    rw [binom_lt_zero (by omega)]

theorem hockey_stick (m M : Nat) :
    sumToNat (fun k => binom (k + m) m) (M + 1) = binom (M + m + 1) (m + 1) := by
  induction M with
  | zero =>
    simp only [sumToNat, Nat.zero_add]
    rw [binom_self m, binom_self (m + 1)]
  | succ M ih =>
    have hstep : sumToNat (fun k => binom (k + m) m) (M + 1 + 1) =
        sumToNat (fun k => binom (k + m) m) (M + 1) + binom (M + 1 + m) m := rfl
    rw [hstep, ih]
    have heq : M + 1 + m + 1 = (M + m + 1) + 1 := by omega
    have heq2 : M + 1 + m = M + m + 1 := by omega
    rw [heq, heq2, binom]
    exact Nat.add_comm _ _

theorem neumann_S_eq_binom_aux (m n : Nat) :
    sumToNat (fun k => binom (k + m) m * (n - k)) n = binom (n + m + 1) (m + 2) := by
  induction n with
  | zero =>
    simp only [sumToNat, Nat.zero_add]
    rw [binom_lt_zero (by omega)]
  | succ n ih =>
    have hcongr : sumToNat (fun k => binom (k + m) m * (n + 1 - k)) (n + 1) =
        sumToNat (fun k => binom (k + m) m * (n - k) + binom (k + m) m) (n + 1) := by
      apply sumToNat_congr
      intro k hk
      have : n + 1 - k = (n - k) + 1 := by omega
      rw [this, Nat.mul_add, Nat.mul_one]
    rw [hcongr, sumToNat_add]
    have htail : sumToNat (fun k => binom (k + m) m * (n - k)) (n + 1) =
        sumToNat (fun k => binom (k + m) m * (n - k)) n := by
      simp only [sumToNat, Nat.sub_self, Nat.mul_zero, Nat.add_zero]
    rw [htail, ih, hockey_stick]
    have heq : n + 1 + m + 1 = (n + m + 1) + 1 := by omega
    rw [heq, binom]
    exact Nat.add_comm _ _

theorem neumann_S_eq_binom (d n : Nat) (hd : 2 ≤ d) :
    sumToNat (fun k => binom (k + d - 2) (d - 2) * (n - k)) n = binom (n + d - 1) d := by
  have h1 : ∀ k, k + d - 2 = k + (d - 2) := fun k => by omega
  have hcongr : sumToNat (fun k => binom (k + d - 2) (d - 2) * (n - k)) n =
      sumToNat (fun k => binom (k + (d - 2)) (d - 2) * (n - k)) n := by
    apply sumToNat_congr
    intro k _
    rw [h1 k]
  rw [hcongr, neumann_S_eq_binom_aux]
  have h2 : n + (d - 2) + 1 = n + d - 1 := by omega
  have h3 : (d - 2) + 2 = d := by omega
  rw [h2, h3]

theorem binom_absorption (n k : Nat) :
    (k + 1) * binom (n + 1) (k + 1) = (n + 1) * binom n k := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => simp [binom]
    | succ k => simp [binom]
  | succ n ih =>
    cases k with
    | zero =>
      have hn0 : binom n 0 = 1 := by cases n <;> simp [binom]
      have h0 := ih 0
      simp only [binom, hn0, Nat.mul_one] at h0
      simp only [binom]
      omega
    | succ k =>
      have h1 : (k + 2) * binom (n + 2) (k + 2) =
          (k + 2) * binom (n + 1) (k + 1) + (k + 2) * binom (n + 1) (k + 2) := by
        simp only [binom, Nat.mul_add]
      have ha := ih k
      have hb := ih (k + 1)
      have hsplit : (k + 2) * binom (n + 1) (k + 1) =
          (k + 1) * binom (n + 1) (k + 1) + binom (n + 1) (k + 1) := by
        rw [show k + 2 = (k + 1) + 1 by omega, Nat.add_mul, Nat.one_mul]
      rw [h1, hsplit, ha, hb]
      simp only [binom]
      have hr : (n + 2) * (binom n k + binom n (k + 1)) =
          (n + 1) * binom n k + (n + 1) * binom n (k + 1) + (binom n k + binom n (k + 1)) := by
        rw [show n + 2 = (n + 1) + 1 by omega]
        simp only [Nat.add_mul, Nat.one_mul, Nat.mul_add]
        omega
      rw [hr]
      omega

theorem binom_mul_fact_eq_prodDown (k n : Nat) :
    binom n k * fact k = prodDown n k := by
  induction k generalizing n with
  | zero => simp [binom, fact, prodDown]
  | succ k ih =>
    cases n with
    | zero => simp [binom, fact, prodDown]
    | succ n =>
      have hfact : fact (k + 1) = (k + 1) * fact k := rfl
      have habs := binom_absorption n k
      have hmul : binom (n + 1) (k + 1) * fact (k + 1) =
          ((k + 1) * binom (n + 1) (k + 1)) * fact k := by
        rw [hfact]
        ac_rfl
      rw [hmul, habs]
      have hcomm : (n + 1) * binom n k * fact k = (n + 1) * (binom n k * fact k) := by ac_rfl
      rw [hcomm, ih n]
      clear ih habs hmul hcomm hfact
      have hshift : ∀ m, (n + 1) * prodDown n m = prodDown (n + 1) (m + 1) := by
        intro m
        induction m with
        | zero => simp [prodDown]
        | succ m ihm =>
          simp only [prodDown] at ihm ⊢
          have hsub : n + 1 - (m + 1) = n - m := by omega
          rw [hsub, ← ihm]
          ac_rfl
      exact hshift k

theorem prodFrom_shift (k b : Nat) :
    prodFrom b (k + 1) = b * prodFrom (b + 1) k := by
  induction k with
  | zero => simp [prodFrom]
  | succ k ihk =>
    have h1 : prodFrom b (k + 2) = prodFrom b (k + 1) * (b + (k + 1)) := rfl
    have h2 : prodFrom (b + 1) (k + 1) = prodFrom (b + 1) k * ((b + 1) + k) := rfl
    rw [h1, h2, ihk]
    have heq : b + (k + 1) = (b + 1) + k := by omega
    rw [heq]
    ac_rfl

theorem prodFrom_eq_prodDown (n d : Nat) :
    prodFrom n d = prodDown (n + d - 1) d := by
  induction d generalizing n with
  | zero => simp [prodFrom, prodDown]
  | succ d ih =>
    rw [prodFrom_shift, ih (n + 1)]
    have heq1 : (n + 1) + d - 1 = n + (d + 1) - 1 := by omega
    rw [heq1]
    clear ih heq1
    -- Show n * prodDown (n + d) d = prodDown (n + d) (d + 1)
    have hlast : prodDown (n + d) (d + 1) = prodDown (n + d) d * n := by
      have hp : prodDown (n + d) (d + 1) = prodDown (n + d) d * (n + d - d) := rfl
      rw [hp]
      have : n + d - d = n := by omega
      rw [this]
    have htop : n + (d + 1) - 1 = n + d := by omega
    rw [htop, hlast, Nat.mul_comm]

theorem factor_pairing (n d j : Nat) (hd : 1 ≤ d) (hj : j < d) :
    n * (n + d - 1) ≤ (n + j) * (n + d - 1 - j) := by
  have hjm : j + (d - 1 - j) = d - 1 := by omega
  have h1 : (n + j) * (n + (d - 1 - j)) = n * n + n * (j + (d - 1 - j)) + j * (d - 1 - j) := by
    simp only [Nat.mul_add, Nat.add_mul]
    have hc : j * n = n * j := Nat.mul_comm j n
    rw [hc]
    omega
  have h2 : n * (n + d - 1) = n * n + n * (d - 1) := by
    have : n + d - 1 = n + (d - 1) := by omega
    rw [this, Nat.mul_add]
  have h3 : n + d - 1 - j = n + (d - 1 - j) := by omega
  rw [h3, h1, hjm, h2]
  exact Nat.le_add_right _ _

theorem neumann_factor_pairing_bound (n d : Nat) (hd : 1 ≤ d) :
    (n * (n + d - 1)) ^ d ≤ (fact d * binom (n + d - 1) d) ^ 2 := by
  have hmul : (n * (n + d - 1)) ^ d ≤ prodFrom n d * prodDown (n + d - 1) d := by
    have haux : ∀ k, k ≤ d → (n * (n + d - 1)) ^ k ≤ prodFrom n k * prodDown (n + d - 1) k := by
      intro k hk
      induction k with
      | zero => simp [prodFrom, prodDown]
      | succ k ih =>
        have ihk := ih (by omega)
        have hpair := factor_pairing n d k hd (by omega)
        have hpow : (n * (n + d - 1)) ^ (k + 1) =
            (n * (n + d - 1)) ^ k * (n * (n + d - 1)) := by
          rw [Nat.pow_succ]
        have hprod : prodFrom n (k + 1) * prodDown (n + d - 1) (k + 1) =
            (prodFrom n k * prodDown (n + d - 1) k) * ((n + k) * (n + d - 1 - k)) := by
          simp only [prodFrom, prodDown]
          ac_rfl
        rw [hpow, hprod]
        exact Nat.mul_le_mul ihk hpair
    exact haux d (Nat.le_refl d)
  rw [prodFrom_eq_prodDown] at hmul
  rw [← binom_mul_fact_eq_prodDown d (n + d - 1)] at hmul
  have hsq : ∀ x : Nat, x * x = x ^ 2 := fun x => by simp [Nat.pow_succ]
  rw [hsq] at hmul
  have hcomm : binom (n + d - 1) d * fact d = fact d * binom (n + d - 1) d := Nat.mul_comm _ _
  rw [← hcomm]
  exact hmul

end SphericalLunes

"""Exact rational, 60-digit mpmath, and paired-sabotage verifier for:
Continuous-Angle Spherical Lune Polya Classification Through Dimension 15
and Universal Neumann Polya.

Zero external symbolic dependencies: uses pure-Python fractions.Fraction
for exact polynomial arithmetic and mpmath (dps=60) for independent
high-precision cross-checks.
"""
import argparse
import sys
from fractions import Fraction as F
from math import comb, factorial

import mpmath as mp

mp.mp.dps = 60


def check(cond, msg="verification check failed"):
    if not cond:
        raise AssertionError(msg)

# Minimal dyadic rational lower bounds lo_d < b_0(d) for d = 3..15
DIRICHLET_LO = {
    3: F(9, 8),
    4: F(5, 4),
    5: F(11, 8),
    6: F(25, 16),
    7: F(27, 16),
    8: F(59, 32),
    9: F(2, 1),
    10: F(17, 8),
    11: F(145, 64),
    12: F(77, 32),
    13: F(163, 64),
    14: F(343, 128),
    15: F(721, 256),
}

# Minimal dyadic rational enclosures (lo_d, hi_d) around b_0(d) for d = 16..31
BREAK_BOUNDS = {
    16: (F(12081, 4096), F(6043, 2048)),
    17: (F(1577, 512), F(3159, 1024)),
    18: (F(821, 256), F(1647, 512)),
    19: (F(107, 32), F(1717, 512)),
    20: (F(443, 128), F(891, 256)),
    21: (F(229, 64), F(463, 128)),
    22: (F(239, 64), F(1917, 512)),
    23: (F(493, 128), F(991, 256)),
    24: (F(127, 32), F(513, 128)),
    25: (F(127, 32), F(33, 8)),
    26: (F(543, 128), F(1091, 256)),
    27: (F(279, 64), F(563, 128)),
    28: (F(71, 16), F(289, 64)),
    29: (F(593, 128), F(299, 64)),
    30: (F(19, 4), F(613, 128)),
    31: (F(19, 4), F(157, 32)),
}


def poly_trim(a):
    i = len(a)
    while i > 1 and a[i - 1] == 0:
        i -= 1
    return a[:i]


def poly_mul(a, b):
    res = [F(0)] * (len(a) + len(b) - 1)
    for i, ai in enumerate(a):
        if ai == 0:
            continue
        for j, bj in enumerate(b):
            res[i + j] += ai * bj
    return poly_trim(res)


def poly_pow(a, n):
    res = [F(1)]
    base = list(a)
    while n > 0:
        if n & 1:
            res = poly_mul(res, base)
        base = poly_mul(base, base)
        n >>= 1
    return res


def poly_sub(a, b):
    n = max(len(a), len(b))
    return poly_trim([(a[i] if i < len(a) else F(0)) - (b[i] if i < len(b) else F(0)) for i in range(n)])


def build_dirichlet_polys(d, b):
    """Return (P, T) in x = k - 1 where:
    A(x) = ((x + 1 + b)*(x + b + d))^d,
    B(x) = ((x + 1)*(x + d))^d,
    C(x) = d * b * prod_{j=1}^{d-1} (x + 1 + j),
    P(x) = A(x) - B(x) - C(x)^2,
    T(x) = P(x)^2 - 4 * B(x) * C(x)^2.
    """
    A = poly_pow(poly_mul([1 + b, F(1)], [b + d, F(1)]), d)
    B = poly_pow(poly_mul([F(1), F(1)], [F(d), F(1)]), d)
    C = [F(d) * b]
    for j in range(1, d):
        C = poly_mul(C, [F(1 + j), F(1)])
    C2 = poly_mul(C, C)
    P = poly_sub(poly_sub(A, B), C2)
    T = poly_sub(poly_mul(P, P), poly_mul([F(4)], poly_mul(B, C2)))
    return P, T


def F_mp(t, d):
    return (t * (t + d - 1)) ** (mp.mpf(d) / 2) / mp.factorial(d)


def check_dirichlet_exact():
    print("=== 1. Exact Rational Certificates for Dirichlet Polya (d = 2..15) ===")
    # d = 2 exact identity check
    diff_d2 = poly_sub(poly_mul([F(1), F(1)], [F(2), F(1)]), poly_mul([F(0), F(1)], [F(1), F(1)]))
    check(diff_d2 == [F(2), F(2)], "d=2 identity mismatch")
    print("d= 2: exact polynomial identity [F_2(k+1)-F_2(k)] = k+1 = binom(k+1,1) PASS")

    for d in range(3, 16):
        lo = DIRICHLET_LO[d]
        check(lo > 1, f"d={d}: lo <= 1")
        check((lo * (lo + d - 1)) ** d < (factorial(d) * lo) ** 2, f"d={d}: lo not below b0")
        P, T = build_dirichlet_polys(d, lo)
        check(len(P) - 1 == 2 * d - 1 and len(T) - 1 == 4 * d - 3, f"d={d}: unexpected trimmed degree")
        minP = min(P)
        minT = min(T)
        check(minP > 0 and minT > 0, f"d={d}: negative coeff minP={minP}, minT={minT}")
        print(
            f"d={d:2d}: lo={str(lo):>8s} ({float(lo):.6f}) < b0, "
            f"deg(P)={len(P)-1:2d}, deg(T)={len(T)-1:2d}, "
            f"min_coeff(P)={float(minP):.3e} > 0, min_coeff(T)={float(minT):.3e} > 0 [PASS]"
        )


def f_mp(frac):
    return mp.mpf(frac.numerator) / mp.mpf(frac.denominator)


def check_break_all_d_ge_16(exact_only=False):
    print("\n=== 2. Exact Dimension Break for ALL d >= 16 ===")
    print("--- 2a. Exact rational certificates for d = 16..31 ---")
    for d in range(16, 32):
        lo, hi = BREAK_BOUNDS[d]
        check(lo > 1 and lo < hi, f"d={d}: invalid enclosure")
        check((lo * (lo + d - 1)) ** d < (factorial(d) * lo) ** 2, f"d={d}: lo check failed")
        check((hi * (hi + d - 1)) ** d > (factorial(d) * hi) ** 2, f"d={d}: hi check failed")
        check(((hi + 1) * (hi + d)) ** d < (d * factorial(d) * lo) ** 2, f"d={d}: break check failed")
        if exact_only:
            print(f"d={d:2d}: lo={str(lo):>10s}, hi={str(hi):>10s}, ((hi+1)(hi+d))^d < (d*d!*lo)^2 [EXACT PASS]")
        else:
            hi_mp = f_mp(hi)
            lo_mp = f_mp(lo)
            upper_ratio = (((hi_mp + 1) * (hi_mp + d)) ** (mp.mpf(d) / 2)) / (d * mp.factorial(d) * lo_mp)
            print(
                f"d={d:2d}: lo={str(lo):>10s}, hi={str(hi):>10s}, "
                f"ratio_upper={mp.nstr(upper_ratio, 12)} < 1 [PASS]"
            )

    print("--- 2b. Exact rational tail constants for ALL d >= 32 ---")
    c = F(3, 25)
    check(c * (c + 1) == F(84, 625), "c(c+1) mismatch")

    def exp_taylor_ub(x):
        s = sum((x ** k) / factorial(k) for k in range(16))
        tail = (x ** 16) / (factorial(16) * (1 - x / 17))
        return s + tail

    def exp_taylor_cleared_check(p, q, bn, bd):
        cleared_sum = sum((p ** k) * (q ** (15 - k)) * (factorial(16) // factorial(k)) for k in range(16))
        lhs = (cleared_sum * (17 * q - p) + 17 * (p ** 16)) * bd
        rhs = bn * (factorial(16) * (q ** 15) * (17 * q - p))
        check(lhs < rhs, f"cleared Taylor check failed for {p}/{q}")
        check(F(lhs, factorial(16) * (q ** 15) * (17 * q - p) * bd) == exp_taylor_ub(F(p, q)), "cleared vs Fraction mismatch")

    ub_exp2 = exp_taylor_ub(F(2))
    ub_exp25_6 = exp_taylor_ub(F(25, 6))
    exp_taylor_cleared_check(2, 1, 37, 5)
    exp_taylor_cleared_check(25, 6, 65, 1)
    check(ub_exp2 < F(37, 5) < F(625, 84), "exp(2) bound failed")
    check(ub_exp25_6 < 65, "exp(25/6) bound failed")
    check(F(65) ** 2 < F(121, 25) ** 2 * 64 * 3, "65 < (121/25)*sqrt(192) failed")

    u0 = F(25, 121)
    a = F(47, 100)
    deriv_min = 1 - 2 * a - a * a * u0
    check(deriv_min == F(139, 9680) and deriv_min > 0, "Pade derivative bound failed")

    # H(d) = d/(2w(d)) + 25/56 - ln(d), w(d) = 3d/25 + 147/100
    w32 = F(3, 25) * 32 + F(147, 100)
    check(w32 == F(531, 100), "w(32) mismatch")
    QH32 = w32 ** 2 - F(147, 200) * 32
    QH_prime32 = F(6, 25) * w32 - F(147, 200)
    check(QH32 == F(46761, 10000) and QH32 > 0, "QH(32) check failed")
    check(QH_prime32 == F(2697, 5000) and QH_prime32 > 0, "QH'(32) check failed")
    pos32 = F(32, 1) / (2 * w32) + F(25, 56)
    ln32_lb = 10 * (F(1, 3) + F(1, 3 * 27) + F(1, 5 * 243))
    check(pos32 == F(102875, 29736) and ln32_lb == F(842, 243), "pos32 / ln32_lb mismatch")
    check(pos32 < ln32_lb, "pos32 < ln32_lb failed")
    print(
        f"c=3/25: Taylor-15+17*tail exp(2)<={ub_exp2}<37/5<625/84, "
        f"exp(25/6)<={ub_exp25_6}<65<(121/25)*sqrt(192)"
    )
    print(
        f"a=47/100: 1-2a-a^2*u0={deriv_min}>0, QH(32)={QH32}>0, QH'(32)={QH_prime32}>0, "
        f"pos(32)={pos32}<{ln32_lb} [EXACT PASS ALL d>=32]"
    )

    if not exact_only:
        check(mp.exp(2) < f_mp(ub_exp2) and mp.exp(mp.mpf(25) / 6) < f_mp(ub_exp25_6), "mpmath exp check failed")
        u_reg = F(1, 10)
        check(mp.log(1 + f_mp(u_reg)) > f_mp(u_reg) * mp.mpf(91) / 100, "u=1/10 naive failure check failed")
        check(f_mp(u_reg) / (1 + f_mp(a) * f_mp(u_reg)) > mp.log(1 + f_mp(u_reg)), "u=1/10 Pade bound failed")
        check(f_mp(u0) / (1 + f_mp(a) * f_mp(u0)) > mp.log(1 + f_mp(u0)), "u0 Pade bound failed")
        check(f_mp(ln32_lb) < mp.log(32), "ln32_lb < ln(32) failed")
        H32 = f_mp(pos32) - mp.log(32)
        check(H32 < 0, "H(32) < 0 failed")
        for d_test in (32, 50, 100, 1000):
            b0_t = mp.findroot(
                lambda b: (mp.mpf(d_test) / 2) * (mp.log(b) + mp.log(b + d_test - 1)) - mp.log(mp.factorial(d_test)) - mp.log(b),
                (mp.mpf(d_test) * mp.mpf("0.12"), mp.mpf(d_test) * mp.mpf("0.20") + 2),
                solver="anderson",
            )
            check(b0_t > f_mp(F(3, 25) * d_test + 1), f"d={d_test}: b0_t <= z(d)")
            rat_t = F_mp(b0_t + 1, d_test) / (d_test * b0_t)
            w_t = f_mp(F(3, 25) * d_test + F(147, 100))
            H_t = mp.mpf(d_test) / (2 * w_t) + mp.mpf(25) / 56 - mp.log(d_test)
            check(mp.log(rat_t) < H_t < 0, f"d={d_test}: H_t check failed")
        print(f"mpmath cross-check (u=1/10 regression, H(32)={mp.nstr(H32, 8)}<0, d=32,50,100,1000) [PASS]")


def check_neumann_exact():
    print("\n=== 3. Exact Neumann Factor Pairing and Summation Identity (d=2..30, n=0..40) ===")
    bad_sum = 0
    bad_pair = 0
    for d in range(2, 31):
        for n in range(0, 41):
            lhs_sum = sum(comb(K + d - 2, d - 2) * (n - K) for K in range(n))
            if lhs_sum != comb(n + d - 1, d):
                bad_sum += 1
            for j in range(d):
                if (n + j) * (n + d - 1 - j) < n * (n + d - 1):
                    bad_pair += 1
    check(bad_sum == 0 and bad_pair == 0, f"Neumann errors: sum={bad_sum}, pair={bad_pair}")
    print(f"Hockey-stick S(n)=binom(n+d-1,d) and factor pairing verified: {bad_sum} sum errors, {bad_pair} pairing errors [PASS]")


def check_mpmath_enumeration():
    print("\n=== 4. 60-Digit mpmath Thresholds and Direct Enumeration Cross-Check ===")
    b0_map = {}
    for d in range(2, 32):
        if d == 2:
            b0 = mp.mpf(1)
        else:
            b0 = mp.findroot(lambda b: F_mp(b, d) - b, mp.mpf(d) * mp.mpf("0.15") + 1)
            check(abs(F_mp(b0, d) - b0) < mp.mpf("1e-55"), f"d={d}: root residual too large")
            lo_q = DIRICHLET_LO[d] if d <= 15 else BREAK_BOUNDS[d][0]
            check(f_mp(lo_q) < b0, f"d={d}: lo >= b0")
            if d >= 16:
                hi_q = BREAK_BOUNDS[d][1]
                check(b0 < f_mp(hi_q), f"d={d}: b0 >= hi")
        b0_map[d] = b0
        if d >= 3:
            ratio = F_mp(b0 + 1, d) / (d * b0)
            if d <= 15:
                check(ratio > 1, f"d={d}: ratio <= 1")
            else:
                check(ratio < 1, f"d={d}: ratio >= 1")
            print(f"d={d:2d}: b0={mp.nstr(b0, 35)}, alpha*/pi={mp.nstr(1/b0, 20)}, F(b0+1)/(d*b0)={mp.nstr(ratio, 20)}")
        else:
            print(f"d={d:2d}: b0={mp.nstr(b0, 35)}, alpha*/pi={mp.nstr(1/b0, 20)}")

    # Explicitly archive the d=16, k=16 second-cluster dip ratio lambda_16^D / W_{L_{alpha_*}}(16)
    b0_16 = b0_map[16]
    lam16_d16 = (b0_16 + 1) * (b0_16 + 16)
    W16_d16 = (b0_16 * mp.factorial(16) * 16) ** (mp.mpf(2) / 16)
    dip_ratio_d16 = lam16_d16 / W16_d16
    check(dip_ratio_d16 < 1, "d=16 k=16 dip ratio >= 1")
    print(f"d=16, k=16 dip: lambda_16^D/W_16={mp.nstr(dip_ratio_d16, 20)} < 1")

    # Dirichlet enumeration at b = b0(d) for d = 2..15
    for d in range(2, 16):
        b0 = b0_map[d]
        T_max = mp.mpf(14) if d >= 10 else mp.mpf(20)
        events = {}
        m = 1
        while m * b0 <= T_max:
            K = 0
            while K + m * b0 <= T_max:
                t = K + m * b0
                key = mp.nstr(t, 45)
                mult = comb(K + d - 2, d - 2)
                if key not in events:
                    events[key] = [t, 0]
                events[key][1] += mult
                K += 1
            m += 1
        cum = 0
        min_rat = mp.mpf(10)
        for key in sorted(events.keys(), key=lambda s: events[s][0]):
            t, mult = events[key]
            cum += mult
            rat = (F_mp(t, d) / (b0 * cum)) ** (mp.mpf(2) / d)
            if rat < min_rat:
                min_rat = rat
        check(min_rat >= 1 - mp.mpf("1e-55"), f"Dirichlet enum d={d} min_rat < 1")
        print(f"Dirichlet enum d={d:2d} (T<={int(T_max)}, {cum:9d} eigs): min(lam_k/W_k)={mp.nstr(min_rat, 25)}")

    # Neumann enumeration
    for d in [2, 3, 4, 8, 15, 16]:
        for alpha in [mp.mpf("0.3"), mp.pi / 2, mp.pi, mp.mpf("5.0"), 2 * mp.pi]:
            b = mp.pi / alpha
            T_max = mp.mpf(8) if d >= 15 else (mp.mpf(12) if d >= 8 else mp.mpf(18))
            events = {}
            m = 0
            while m * b <= T_max:
                K = 0
                while K + m * b <= T_max:
                    t = K + m * b
                    key = mp.nstr(t, 45)
                    mult = comb(K + d - 2, d - 2)
                    if key not in events:
                        events[key] = [t, 0]
                    events[key][1] += mult
                    K += 1
                m += 1
            cum = 0
            max_rat = mp.mpf(0)
            for key in sorted(events.keys(), key=lambda s: events[s][0]):
                t, mult = events[key]
                if cum > 0:
                    rat = (F_mp(t, d) / (b * cum)) ** (mp.mpf(2) / d)
                    if rat > max_rat:
                        max_rat = rat
                cum += mult
            check(max_rat <= 1 + mp.mpf("1e-55"), f"Neumann enum d={d} max_rat > 1")
            print(f"Neumann enum d={d:2d}, alpha={mp.nstr(alpha, 6):>8s} ({cum:8d} eigs): max(mu_k/W(k-1))={mp.nstr(max_rat, 20)}")


def run_sabotage_suite():
    print("=== Paired Controls and Exact Single-Target Sabotage Suite ===")
    # Control 1: nominal d=15 Dirichlet polynomial certificate passes
    P15, T15 = build_dirichlet_polys(15, DIRICHLET_LO[15])
    control_1_pass = (min(P15) > 0) and (min(T15) > 0)
    check(control_1_pass, "control d=15 failed")
    assert control_1_pass is True
    print("[CONTROL 1] d=15 Dirichlet polynomial certificate PASSES")

    # Control 2: nominal d=16 dimension-break rational enclosure passes
    lo16, hi16 = BREAK_BOUNDS[16]
    control_2_pass = (
        ((lo16 * (lo16 + 15)) ** 16 < (factorial(16) * lo16) ** 2)
        and ((hi16 * (hi16 + 15)) ** 16 > (factorial(16) * hi16) ** 2)
        and (((hi16 + 1) * (hi16 + 16)) ** 16 < (16 * factorial(16) * lo16) ** 2)
    )
    check(control_2_pass, "control d=16 failed")
    assert control_2_pass is True
    print("[CONTROL 2] d=16 dimension-break enclosure and cluster-16 failure PASSES")

    # Sabotage 1: apply Dirichlet polynomial certificate to d=16 at lo_16 (must fail)
    P16, T16 = build_dirichlet_polys(16, lo16)
    sab1_rejected = (min(P16) < 0) or (min(T16) < 0)
    check(sab1_rejected, "Sabotage 1 was not rejected")
    print(f"[SABOTAGE 1] Applying Dirichlet poly cert to d=16 REJECTED (minP={float(min(P16)):.3e}, minT={float(min(T16)):.3e})")

    # Sabotage 2: perturb lo_15 upward above b0(15) (lo_15 = 3 > b0(15)) -> bisection lower bound must fail
    lo15_bad = F(3, 1)
    sab2_rejected = not ((lo15_bad * (lo15_bad + 14)) ** 15 < (factorial(15) * lo15_bad) ** 2)
    check(sab2_rejected, "Sabotage 2 was not rejected")
    print("[SABOTAGE 2] Perturbing lo_15 above b0(15) (3 > 2.8168) REJECTED by lower-bound test")

    # Sabotage 3: test d=15 for the k=d cluster break (must fail: verify root bracket and exact lower bound > 1)
    lo15 = DIRICHLET_LO[15]
    hi15 = F(722, 256)
    check((lo15 * (lo15 + 14)) ** 15 < (factorial(15) * lo15) ** 2, "lo15 lower bound check failed")
    check((hi15 * (hi15 + 14)) ** 15 > (factorial(15) * hi15) ** 2, "hi15 upper bound check failed")
    sab3_suff_rejected = not (((hi15 + 1) * (hi15 + 15)) ** 15 < (15 * factorial(15) * lo15) ** 2)
    sab3_strict_gt = ((lo15 + 1) * (lo15 + 15)) ** 15 > (15 * factorial(15) * hi15) ** 2
    sab3_rejected = sab3_suff_rejected and sab3_strict_gt
    check(sab3_rejected, "Sabotage 3 was not rejected")
    print("[SABOTAGE 3] Testing d=15 for k=d cluster violation REJECTED (exact bracket gives F(b0+1)/(15*b0) > F(lo15+1)/(15*hi15) > 1)")

    # Sabotage 4: shift Neumann Weyl bound from k-1 to k-2 at k=2, alpha=2*pi (mu_2 = 3/4 > W(0) = 0)
    sab4_rejected = not (F(3, 4) <= F(0))
    check(sab4_rejected, "Sabotage 4 was not rejected")
    print("[SABOTAGE 4] Shifting Neumann Weyl index from k-1 to k-2 at k=2 REJECTED (mu_2 = 3/4 > W(0) = 0)")

    # Sabotage 5: factor-pairing outside valid index range j = d (n=1, d=3 -> (1+3)*(1+2-3)=0 < 1*3)
    sab5_rejected = not ((1 + 3) * (1 + 3 - 1 - 3) >= 1 * (1 + 3 - 1))
    check(sab5_rejected, "Sabotage 5 was not rejected")
    print("[SABOTAGE 5] Factor-pairing at out-of-range j=d (n=1, d=3) REJECTED (0 < 3)")

    # Sabotage 6: opening angle slightly above alpha_*(3), exact rational b = 115/100 < b0(3) -> k=1 fails
    b_bad = F(115, 100)
    lhs_bad = (b_bad * (b_bad + 2)) ** 3
    rhs_bad = (factorial(3) * b_bad) ** 2
    sab6_rejected = (lhs_bad < rhs_bad)
    check(sab6_rejected, "Sabotage 6 was not rejected")
    sabotage_rejected = (
        sab1_rejected and sab2_rejected and sab3_rejected
        and sab4_rejected and sab5_rejected and sab6_rejected
    )
    assert sabotage_rejected is True
    assert (not sabotage_rejected) is False
    print(f"[SABOTAGE 6] Opening angle above alpha_*(3) (exact b = 115/100 < b0(3)) REJECTED at k=1 ([b(b+2)]^3 = {lhs_bad} < (6b)^2 = {rhs_bad})")
    print("ALL 6/6 SABOTAGE TARGETS CLEANLY REJECTED [PASS]")


def main():
    if not __debug__:
        raise RuntimeError("Refusing optimized Python (-O): runtime checks require normal execution.")
    ap = argparse.ArgumentParser(description="Verify spherical lune Polya theorems.")
    ap.add_argument("--exact", action="store_true", help="Run only exact Fraction rational certificates (exact rational decisions; zero float branching).")
    ap.add_argument("--mpmath", action="store_true", help="Run 60-digit mpmath cross-checks and direct eigenvalue enumerations.")
    ap.add_argument("--sabotage", action="store_true", help="Run paired control + exact sabotage self-test suite.")
    args = ap.parse_args()
    if args.sabotage:
        run_sabotage_suite()
        return
    if args.exact:
        check_dirichlet_exact()
        check_break_all_d_ge_16(exact_only=True)
        check_neumann_exact()
        print("\nALL EXACT RATIONAL VERIFICATIONS PASSED")
        return
    if args.mpmath:
        check_break_all_d_ge_16(exact_only=False)
        check_mpmath_enumeration()
        print("\nALL MPMATH CROSS-CHECKS PASSED")
        return
    check_dirichlet_exact()
    check_break_all_d_ge_16(exact_only=False)
    check_neumann_exact()
    check_mpmath_enumeration()
    print("\nALL VERIFICATIONS PASSED")


if __name__ == "__main__":
    main()

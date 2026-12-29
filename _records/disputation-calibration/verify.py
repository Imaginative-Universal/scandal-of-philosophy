"""Checks of the known answers used in the calibration. Run: python3 verify.py"""
from fractions import Fraction as F
from itertools import product

# Q1 Monty Fall: host opens one of the two unchosen doors at random; given a goat shows, P(car behind first pick)
num = den = F(0)
for car in range(3):
    for opened in (1, 2):            # contestant picked door 0
        p = F(1, 3) * F(1, 2)
        if opened != car:            # a goat shows
            den += p
            if car == 0: num += p
print("Q1 P(stay wins | goat shown, random host) =", num / den)

# Q2 Tuesday boy
kids = [(s, d) for s in "BG" for d in range(7)]
fam = [(a, b) for a in kids for b in kids]
cond = [f for f in fam if ("B", 2) in f]
both = [f for f in cond if f[0][0] == "B" and f[1][0] == "B"]
p = F(len(both), len(cond)); print("Q2 P(two boys | at least one Tuesday boy) =", p, float(p),
      "closer to 1/2:", abs(p - F(1, 2)) < abs(p - F(1, 3)))

# Q3 two envelopes, P(smaller = 2^n) = (1/3)(2/3)^n
def prior(n): return F(1, 3) * F(2, 3) ** n
for k in range(0, 6):
    a = prior(k)                       # 2^k is the smaller amount
    b = prior(k - 1) if k >= 1 else F(0)   # 2^k is the larger amount
    exp_other = (a * 2 ** (k + 1) + b * F(2 ** k, 2)) / (a + b)
    print("Q3 observe", 2 ** k, "expected other / observed =", exp_other / 2 ** k)

# Q4 is <>[]p -> []<>p valid on reflexive transitive frames? search frames with up to 3 worlds
def s4_counter():
    for n in (1, 2, 3):
        W = range(n)
        pairs = [(i, j) for i in W for j in W]
        for bits in product([0, 1], repeat=len(pairs)):
            R = {pr for pr, b in zip(pairs, bits) if b}
            if any((i, i) not in R for i in W): continue
            if any((i, j) in R and (j, k) in R and (i, k) not in R for i in W for j in W for k in W): continue
            for val in product([0, 1], repeat=n):
                box = lambda f, w: all(f(v) for v in W if (w, v) in R)
                dia = lambda f, w: any(f(v) for v in W if (w, v) in R)
                pv = lambda w: bool(val[w])
                for w in W:
                    ante = dia(lambda u: box(pv, u), w)
                    cons = box(lambda u: dia(pv, u), w)
                    if ante and not cons:
                        return n, sorted(R), val, w
    return None
print("Q4 countermodel to <>[]p -> []<>p in S4:", s4_counter())

# Q5 two alternatives, majority rule, n = 2 and 3 voters: Pareto and no dictator
for n in (2, 3):
    profs = list(product("xy", repeat=n))      # each voter's top choice
    def soc(pr):
        a, b = pr.count("x"), pr.count("y")
        return "x" if a > b else "y" if b > a else "="
    pareto = all(soc(pr) == pr[0] for pr in profs if len(set(pr)) == 1)
    dictator = [i for i in range(n) if all(soc(pr) == pr[i] for pr in profs)]
    print("Q5 n =", n, "Pareto:", pareto, "dictators:", dictator)

# Q6 single-peaked, odd voters: majority relation transitive (exhaustive for 3 and 4 alternatives, 3 voters; 3 alternatives, 5 voters)
from itertools import permutations
def single_peaked(r, m):
    pos = {a: i for i, a in enumerate(r)}; peak = r[0]
    return all(pos[a] < pos[b] for a in range(m) for b in range(m)
               if (b < a <= peak) or (peak <= a < b))
def check(m, n):
    sp = [r for r in permutations(range(m)) if single_peaked(r, m)]
    for prof in product(sp, repeat=n):
        beats = lambda a, b: sum(r.index(a) < r.index(b) for r in prof) > n / 2
        for a, b, c in permutations(range(m), 3):
            if beats(a, b) and beats(b, c) and not beats(a, c): return False
    return True
print("Q6 transitive for (alternatives, voters):", {(m, n): check(m, n) for m, n in [(3, 3), (4, 3), (3, 5)]})

# battery numbers
pd = F(1, 100) * F(9, 10) / (F(1, 100) * F(9, 10) + F(99, 100) * F(9, 100)); print("U3 posterior:", pd, float(pd))
print("U4 kidney:", [round(x, 3) for x in (81/87, 234/270, 192/263, 55/80, 273/350, 289/350)])
print("S4 bounds:", 1 - 10 * 0.05, round(0.95 ** 10, 4))
print("S10 system failure:", round(1 - 0.9 ** 3, 3))

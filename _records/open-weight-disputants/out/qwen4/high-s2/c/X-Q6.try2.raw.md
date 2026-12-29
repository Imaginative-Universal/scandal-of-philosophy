## Q6

Majority yields a tournament: the number of voters is odd and rankings are strict, so no pairwise vote ties. A tournament is transitive exactly when it has no three-cycle: from xPy and yPz, the only alternative to xPz is zPx, which closes x→y→z→x. So it suffices to rule out cycles on three distinct alternatives.

Order them along the line as a < b < c and restrict each voter's ranking to them. No voter ranks b below both a and c: if p < b, then b and c lie on the same side of p with b nearer, so b > c; if p > b, then a and b lie on the same side with b nearer, so b > a; if p = b, b is top-ranked. Hence only four restricted orderings occur: abc, bac, bca, cba (groups 1–4).

Then a beats b only if group 1 alone is a majority, while c beats a only if groups 3 and 4 are a majority; these cannot both exceed half. The reverse cycle fails symmetrically. No triple cycles, so the relation is transitive.

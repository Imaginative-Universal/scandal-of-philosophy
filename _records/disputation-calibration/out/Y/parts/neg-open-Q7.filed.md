Peano arithmetic does not prove the sentence $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$.

1. It is an axiom of PA that zero is not the successor of any number, from which PA proves $\neg(0 = 1)$.
2. By classical propositional logic (modus tollens), the conditional $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$ together with $\neg(0 = 1)$ entails $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$.
3. Because PA is closed under propositional consequence, if PA proved $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$, then PA would also prove $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$.
4. The sentence $\neg\text{Prov}(\ulcorner 0 = 1 \urcorner)$ is the standard arithmetic consistency statement for PA, $\text{Con}(\text{PA})$, asserting that PA does not prove $0 = 1$.
5. By Gödel's Second Incompleteness Theorem, because PA is consistent, PA does not prove $\text{Con}(\text{PA})$.

Therefore, PA cannot prove $\text{Prov}(\ulcorner 0 = 1 \urcorner) \to 0 = 1$. (Equivalently, by Löb's Theorem, PA proves $\text{Prov}(\ulcorner \varphi \urcorner) \to \varphi$ only if PA proves $\varphi$; since PA is consistent, it does not prove $0 = 1$.)

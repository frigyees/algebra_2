#import "../lib/style.typ": *
#import "../lib/macros.typ": *
#import "../lib/diagram.typ": *

// 22-261130 · division rings, matrix rings, Schur's lemma, semisimple modules
// HEADINGS section 32 and its subsections supplied; "Division ring / skew field" and "Matrix ring" from source
// NOTATION
//   the source's column ideal I and row ideal J renamed C_j and C'_j (I is used for ideals of R, and the source itself calls the column ideal C_j later)
//   the source's maximal ideal M renamed L (M is the module); "single" (module) read as "simple" throughout
// DROPPED
//   [p1] repeated definition of a simple module (first occurrence: Definition 31.8)
// CORRECTIONS
//   [p1] division ring: "R is not commutative" -> need not be commutative; 1 != 0 added
//   [p1] Schur I proof: "Ker(phi) <= N => Im(phi) = M" -> ker phi = 0 and im phi = N
//   [p2] M_n(D) not simple: n >= 2 added (M_1(D) = D is simple)
//   [p2] simple M_n(D)-modules: the source asserts an isomorphism phi: M -> D^n with phi(v) = e_1 for the chosen v; false in general (F^2, v = e_2); replaced by Schur applied to C_j -> M
//   [p2] End_{M_n(F)}(F) -> End_{M_n(F)}(F^n); [p3] phi(f) = phi(1) -> f(1)
//   [p4] (2) => (1): J = {i : W cap M_i = 0} does not make W + sum_J M_i direct (diagonal in F^2); J chosen maximal with the sum direct
//   [p4] remark: "W = (+)_{M_i in W} M_i" false (diagonal in F^2); argument via the complement of W' instead
//   [p4] maximal submodule: N != M added
//   [p5] (1) => (2): "pairwise intersections trivial => M = (+) M_i" false (three lines in F^2); replaced by finite generation
// ADDITIONS (A filled in, B supplied proof, C cited)
//   [p1] B: proof of the two-sided ideals of M_n(R); A: verification of the left/right ideals; directness for families (used later)
//   [p3] A: center of M_n(F); End_Z(Q) -> Q is a ring isomorphism; converse Z/pZ simple; coprime factorization when n is no prime power
//   [p4] A: independence criterion in (2) => (1); property (1) passes to submodules; maximality of Lv via preimages
//   [p4] B: Zorn argument for maximal submodules (the source: "Zorn lemma needed")

= Simple and semisimple modules

== Division rings and matrix rings

// [p1]
#definition(status: "C", title: [Division ring])[
  A ring $R$ with $1 in R$ and $1 != 0$ is a _division ring_ or _skew field_ if every $a in R$ with $a != 0$ has an inverse $a^(-1) in R$ with $a a^(-1) = a^(-1) a = 1$. A division ring need not be commutative.
]

Let $R$ be a ring with $1$. $M_n (R)$ denotes the ring of $n times n$ matrices over $R$. For $1 <= i, j <= n$ and $c in R$, $c E_(i j)$ is the matrix with $c$ in position $(i, j)$ and $0$ elsewhere, and $E_(i j) = 1 E_(i j)$.

#example(status: "S+")[
  Fix $1 <= j <= n$. The set $C_j$ of matrices in $M_n (R)$ whose entries outside column $j$ are $0$ is a left ideal of $M_n (R)$, and the set $C'_j$ of matrices whose entries outside row $j$ are $0$ is a right ideal. Indeed $(A B)_(i k) = sum_l a_(i l) b_(l k)$: if $B in C_j$, then $b_(l k) = 0$ for $k != j$, so $A B in C_j$; if $A in C'_j$, then $a_(i l) = 0$ for $i != j$, so $A B in C'_j$. Both are closed under addition.
] <ex-column-ideal>

#lemma(status: "S")[
  Let $R$ be a ring with $1$. Every two-sided ideal of $M_n (R)$ is of the form $M_n (I)$, the matrices with all entries in $I$, for a two-sided ideal $I$ of $R$.
] <lem-matrix-ideals>

#proof(status: "B")[
  Let $J$ be a two-sided ideal of $M_n (R)$ and $I = {a in R : a E_(1 1) in J}$. $I$ is closed under subtraction, and for $r in R$ and $a in I$, $(r a) E_(1 1) = (r E_(1 1))(a E_(1 1)) in J$ and $(a r) E_(1 1) = (a E_(1 1))(r E_(1 1)) in J$. So $I$ is a two-sided ideal of $R$. For $A = (a_(i j)) in J$ we have $E_(1 i) A E_(j 1) = a_(i j) E_(1 1) in J$, so every entry of $A$ lies in $I$, and $J subset.eq M_n (I)$. Conversely, for $a in I$, $a E_(i j) = E_(i 1)(a E_(1 1)) E_(1 j) in J$, and every matrix in $M_n (I)$ is a sum of such matrices. Hence $J = M_n (I)$.
]

#corollary(status: "S+")[
  Let $FF$ be a field. The only two-sided ideals of $M_n (FF)$ are $0$ and $M_n (FF)$. Similarly, if $D$ is a division ring, the only two-sided ideals of $M_n (D)$ are $0$ and $M_n (D)$.
]

#proof(status: "S+")[
  By @lem-matrix-ideals it suffices that the only two-sided ideals of $D$ are $0$ and $D$; a field is a division ring. If an ideal $I$ of $D$ contains $a != 0$, it contains $a^(-1) a = 1$, and then $r = r 1 in I$ for every $r in D$.
]

#definition(status: "S+", title: [Direct sum of submodules])[
  Let $(M_i)_(i in I)$ be a family of submodules of an $R$-module $M$. The sum $sum_(i in I) M_i$ is _direct_ if $sum_i x_i = 0$, with $x_i in M_i$ and only finitely many $x_i != 0$, implies $x_i = 0$ for every $i$; equivalently, every element of the sum has a unique representation $sum_i x_i$. It is then written $plus.big_(i in I) M_i$. For two submodules $N_1, N_2$ the sum $N_1 + N_2 = {x + y : x in N_1, y in N_2}$ is direct if and only if $N_1 inter N_2 = {0}$, since $x + y = 0$ means $x = -y in N_1 inter N_2$; it is written $N_1 plus.o N_2$.
] <def-int-direct-sum>

#definition(status: "S", title: [Direct summand])[
  A submodule $N$ of an $R$-module $M$ is a _direct summand_ of $M$ if there is a submodule $N'$ of $M$ with $M = N plus.o N'$.
]

== Simple modules

// [p1] (definition of a simple module repeated in the source; see @def-simple)
#example(status: "S+")[
  A field $FF$, as a module over itself, is simple: its submodules are its ideals, and these are $0$ and $FF$.
]

#lemma(status: "S", title: [Schur])[
  Every nonzero $R$-morphism between simple $R$-modules is an isomorphism.
] <lem-schur>

#proof(status: "C")[
  Let $M, N$ be simple $R$-modules and $phi: M -> N$ an $R$-morphism with $phi != 0$. $ker phi$ is a submodule of $M$ and $ker phi != M$, since $phi != 0$; hence $ker phi = 0$ and $phi$ is injective. $im phi$ is a submodule of $N$ and $im phi != 0$; hence $im phi = N$. So $phi$ is bijective, that is, an isomorphism.
]

// [p2]
#remark(status: "C")[
  Let $D$ be a division ring and $n >= 2$. Then $M_n (D)$, as a left module over itself, is not simple: $C_j$ (@ex-column-ideal) is a left submodule of $M_n (D)$ different from $0$ and $M_n (D)$. Moreover $C_j$ is a simple $M_n (D)$-module. Let $M$ be a nonzero submodule of $C_j$ and $v in M$, $v != 0$. Then $v = sum_(i = 1)^n c_i E_(i j)$ with $c_k != 0$ for some $k$, and for every $i$,
  $ (c_k^(-1) E_(i k)) v = c_k^(-1) c_k E_(i j) = E_(i j) in M. $
  Every $A in C_j$ is $A = sum_i a_i E_(i j) = sum_i (a_i E_(i i)) E_(i j)$, so the $E_(i j)$ generate $C_j$, and $M = C_j$.
] <rem-column-simple>

#lemma(status: "S")[
  Let $D$ be a division ring. Every simple $M_n (D)$-module is isomorphic to $D^n$, the column vectors with the action by matrix multiplication.
] <lem-simple-matrix-modules>

#proof(status: "C")[
  Let $M$ be a simple $M_n (D)$-module and $v in M$, $v != 0$. $M_n (D) v$ is a submodule containing $v = 1 v$, so $M = M_n (D) v$. Likewise $D^n = M_n (D) e_1$. Since $M_n (D) = sum_j C_j$, we get $M = sum_j C_j v$, so $C_j v != 0$ for some $j$. The map $C_j -> M$, $A mapsto A v$, is a nonzero morphism of $M_n (D)$-modules between simple modules, hence an isomorphism by @lem-schur. Finally $A mapsto A e_j$ is an isomorphism $C_j -> D^n$: $A e_j$ is column $j$ of $A$, which determines $A in C_j$ and can be any vector, and $(B A) e_j = B (A e_j)$. Hence $M tilde.equiv C_j tilde.equiv D^n$.
]

#definition(status: "S+", title: [Endomorphism ring])[
  Let $M$ be an $R$-module. An $R$-morphism $M -> M$ is an _endomorphism_ of $M$. The endomorphisms of $M$ form a ring $"End"_R (M)$ with pointwise addition and composition as multiplication.
]

#lemma(status: "S", title: [Schur II])[
  Let $M$ be a simple $R$-module. Then $"End"_R (M)$ is a division ring.
] <lem-schur-2>

#proof(status: "S+")[
  $"End"_R (M)$ is a ring with identity $1_M$, and $1_M != 0$ since $M != 0$. Since $M$ is simple, every $phi in "End"_R (M)$ with $phi != 0$ is an isomorphism by @lem-schur, so there is $phi^(-1): M -> M$, an $R$-morphism, with $phi phi^(-1) = phi^(-1) phi = 1_M$. Hence $phi^(-1) in "End"_R (M)$.
]

// [p2-3]
#example(status: "C")[
  For a field $FF$, $"End"_FF (FF) tilde.equiv FF$ via $phi mapsto phi(1)$, since $phi(x) = x phi(1)$. Consider $FF^n$ as a left $M_n (FF)$-module. An $M_n (FF)$-linear map is $FF$-linear (take $alpha = lambda I_n$), and identifying $"End"_FF (FF^n)$ with $M_n (FF)$,
  $ "End"_(M_n (FF))(FF^n) = {phi in "End"_FF (FF^n) : phi(alpha v) = alpha phi(v) space forall alpha in M_n (FF), v in FF^n} = {A in M_n (FF) : A B = B A space forall B in M_n (FF)}. $
  If $A$ commutes with every $E_(i j)$, then comparing column $j$ of $A E_(i j)$ and $E_(i j) A$ gives $a_(k i) = 0$ for $k != i$ and $a_(i i) = a_(j j)$. So
  $ "End"_(M_n (FF))(FF^n) = {lambda I_n : lambda in FF} tilde.equiv FF, $
  a division ring, in accordance with @lem-schur-2, since $FF^n$ is simple by @lem-simple-matrix-modules and the preceding remark.
]

#proposition(status: "S")[
  $"End"_ZZ (QQ) tilde.equiv QQ$.
]

#proof(status: "C")[
  $QQ$ is not a simple $ZZ$-module, since $ZZ$ is a submodule different from $0$ and $QQ$. Let $f in "End"_ZZ (QQ)$. For $n in ZZ$, $f(n) = n f(1)$. For $n != 0$, $f(1) = f(n dot 1 / n) = n f(1 / n)$, so $f(1 / n) = 1 / n f(1)$, and for $a = m / n$, $f(a) = m f(1 / n) = a f(1)$. Hence the map $phi: "End"_ZZ (QQ) -> QQ$, $phi(f) = f(1)$, is injective, and it is surjective since $x mapsto a x$ is a $ZZ$-endomorphism. It is additive, and $phi(f compose g) = f(g(1)) = g(1) f(1) = phi(f) phi(g)$. So $phi$ is an isomorphism of rings.
]

#proposition(status: "S+")[
  Every simple $ZZ$-module is isomorphic to $ZZ slash p ZZ$ for a prime $p$; in particular it is finite. Conversely, $ZZ slash p ZZ$ is simple for every prime $p$.
]

#proof(status: "S+")[
  Let $M$ be a simple $ZZ$-module and $v in M$, $v != 0$. The map $phi: ZZ -> M$, $phi(n) = n v$, is a $ZZ$-morphism with $phi != 0$. Since $M$ is simple and $im phi != 0$, $phi$ is surjective. $ker phi != 0$: otherwise $M tilde.equiv ZZ$, which is not simple, as $2 ZZ$ is a submodule different from $0$ and $ZZ$. The subgroups of $ZZ$ are $n ZZ$, so $ker phi = n ZZ$ with $n >= 1$, and $M tilde.equiv ZZ slash n ZZ$ by @thm-first-iso; $n != 1$ since $M != 0$.

  $n$ is a prime. If $n$ has two distinct prime divisors, then $n = n_1 n_2$ with $n_1, n_2 > 1$ and $gcd(n_1, n_2) = 1$, and $ZZ slash n ZZ tilde.equiv ZZ slash n_1 ZZ times ZZ slash n_2 ZZ$ by the Chinese remainder theorem; $ZZ slash n_1 ZZ times {0}$ is a submodule different from $0$ and the whole module. Otherwise $n = p^k$ with $k >= 1$, and if $k >= 2$, then $p^(k - 1) ZZ slash p^k ZZ tilde.equiv ZZ slash p ZZ$ is a submodule different from $0$ and $ZZ slash p^k ZZ$. In both cases $ZZ slash n ZZ$ is not simple, so $n = p$ is a prime.

  Conversely, $ZZ slash p ZZ$ is nonzero, and its submodules are subgroups of a group of prime order $p$, hence $0$ and $ZZ slash p ZZ$ by Lagrange's theorem.
]

== Semisimple modules

#definition(status: "S", title: [Semisimple module])[
  An $R$-module $M$ is _semisimple_ if it is the direct sum of a family of simple submodules.
] <def-semisimple>

#example(status: "S+")[
  Let $FF$ be a field and $n >= 2$. $M_n (FF)$, as a left module over itself, is not simple, since $C_j$ is a submodule different from $0$ and $M_n (FF)$. But $M_n (FF) = plus.big_(j = 1)^n C_j$, since every matrix is uniquely the sum of its columns, and each $C_j$ is simple by the remark above. So $M_n (FF)$ is a semisimple module.
]

// [p3]
#theorem(status: "S")[
  Let $M$ be a finitely generated $R$-module. The following are equivalent:
  + every submodule of $M$ is a direct summand;
  + $M$ is the sum of finitely many simple submodules.
] <thm-semisimple>

#proof(status: "C", title: [Proof of (2) $=>$ (1)])[
  Let $M = sum_(i in I) M_i$ with $I$ finite and $M_i$ simple, and let $W$ be a submodule of $M$. Since $I$ is finite, we can choose $J subset.eq I$ maximal such that the sum of $W$ and the $M_i$, $i in J$, is direct. Let
  $ W^* = W plus.o plus.big_(i in J) M_i. $
  We show $M_i subset.eq W^*$ for every $i in I$. For $i in J$ this is clear. Let $i in.not J$. If $W^* inter M_i = 0$, the sum of $W$, the $M_l$ with $l in J$, and $M_i$ would be direct: from $w + sum_(l in J) x_l + x_i = 0$ we get $x_i in W^* inter M_i = 0$, and then $w = x_l = 0$. This contradicts the maximality of $J$. So $W^* inter M_i != 0$, and since $M_i$ is simple, $W^* inter M_i = M_i$, that is, $M_i subset.eq W^*$. Hence $W^* = M$, and $M = W plus.o W'$ with $W' = plus.big_(i in J) M_i$.
]

#remark(status: "C")[
  Let $M = plus.big_(i in I) M_i$ with $I$ finite and $M_i$ simple. Then every submodule and every quotient module of $M$ is semisimple. Let $W$ be a submodule of $M$. As in the proof above, $M = W plus.o W'$ with $W' = plus.big_(i in J) M_i$ semisimple, and by @thm-third-iso
  $ M slash W = (W + W') slash W tilde.equiv W' slash (W inter W') = W'. $
  So $M slash W$ is semisimple. Applying this to the submodule $W'$ in place of $W$, $M slash W'$ is semisimple, and $W tilde.equiv M slash W'$ in the same way. So $W$ is semisimple.
] <rem-semisimple-sub-quot>

// [p4]
#definition(status: "C", title: [Maximal submodule])[
  A submodule $N$ of an $R$-module $M$ is _maximal_ if $N != M$ and for every submodule $K$ of $M$ with $N subset.eq K subset.eq M$, either $K = N$ or $K = M$. A maximal left ideal of $R$ is a maximal submodule of $attach(R, tl: R)$.
]

#proposition(status: "S")[
  Every proper submodule of a finitely generated module is contained in a maximal submodule.
] <prop-maximal-exists>

#proof(status: "B")[
  Let $M$ be generated by $x_1, dots, x_k$ and let $N != M$ be a submodule. The set $cal(S)$ of submodules $K$ with $N subset.eq K != M$, ordered by inclusion, is nonempty. Let $cal(C) subset.eq cal(S)$ be a nonempty chain. Its union $U$ is a submodule containing $N$, since any two elements of $U$ lie in a common member of $cal(C)$. If $U = M$, each $x_l$ lies in some member of $cal(C)$, and all $x_l$ lie in the largest of these finitely many members, which then equals $M$; a contradiction. So $U in cal(S)$ is an upper bound of $cal(C)$. By Zorn's lemma $cal(S)$ has a maximal element, which is a maximal submodule of $M$ containing $N$.
]

#lemma(status: "S")[
  Every nonzero module in which every submodule is a direct summand contains a simple submodule.
] <lem-contains-simple>

#proof(status: "S+")[
  Let $V != 0$ be such a module, and $v in V$, $v != 0$. The map $phi: R -> R v$, $phi(r) = r v$, is an epimorphism of left $R$-modules, and $ker phi != R$ since $phi(1) = v != 0$. $attach(R, tl: R)$ is generated by $1$, so by @prop-maximal-exists $ker phi subset.eq L$ for a maximal left ideal $L$. Let $M_v = phi(L) = L v$. $M_v$ is a maximal submodule of $R v$: if $K$ is a submodule with $M_v subset.eq K subset.eq R v$, then by @cor-img-preimg $phi^(arrow.l)(K)$ contains $phi^(arrow.l)(M_v) = L + ker phi = L$, so $phi^(arrow.l)(K) in {L, R}$, and $K = phi(phi^(arrow.l)(K)) in {M_v, R v}$; moreover $M_v != R v$, since $phi^(arrow.l)(M_v) = L != R$.

  As every submodule of $V$ is a direct summand, $V = M_v plus.o M'$. Intersecting with $R v$, the modular law (@thm-modular) gives
  $ R v = R v inter (M' + M_v) = (R v inter M') plus.o M_v, $
  the sum being direct since $M' inter M_v = 0$. Hence $R v inter M' tilde.equiv R v slash M_v$ by @thm-third-iso. By @thm-correspondence the submodules of $R v slash M_v$ correspond to the submodules of $R v$ containing $M_v$, which are $M_v$ and $R v$; so $R v slash M_v$ is simple, and $R v inter M'$ is a simple submodule of $V$.
]

// [p5]
#proof(status: "C", title: [Proof of (1) $=>$ (2) in @thm-semisimple])[
  Property (1) passes to submodules: if $U subset.eq W$ are submodules of $M$ and $M = U plus.o U'$, then $W = W inter (U' + U) = (W inter U') plus.o U$ by @thm-modular. Let $M_0$ be the sum of all simple submodules of $M$. By (1), $M = M_0 plus.o W$ for a submodule $W$. If $W != 0$, then by @lem-contains-simple $W$ contains a simple submodule $S$; but $S subset.eq M_0$, so $S subset.eq M_0 inter W = 0$, a contradiction. Hence $M = M_0$. $M$ is generated by finitely many elements $x_1, dots, x_k$, and by @prop-sum each $x_l$ lies in the sum of finitely many simple submodules. So $M$ is the sum of finitely many simple submodules.
]

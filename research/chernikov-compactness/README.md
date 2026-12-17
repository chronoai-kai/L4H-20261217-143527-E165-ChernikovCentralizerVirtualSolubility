# Uniform finite-subgroup bounds and virtual solubility

Let $G$ be locally finite and fix $x\in G$. Suppose there are two
integers $B,d$ such that every finite subgroup containing $x$ has
a subgroup with index at most $B$ and derived length at most $d$.
Lean verifies that $G$ then has a subgroup with the same two bounds.
The finite subgroups used in the proof need no normality condition
on the chosen soluble subgroups.

For each finite subset $S$ of $G$, choose such a subgroup $R_S$ of
$\langle S,x\rangle$. Take an ultrafilter extending the filter of
tails under inclusion of finite subsets. Define $H$ by declaring
$g\in H$ when $g\in R_S$ eventually along the ultrafilter. Closure
under products and inverses makes $H$ a subgroup. Induction on the
derived series shows that an element of the $d$th derived subgroup
of $H$ belongs to the corresponding subgroup of $R_S$ eventually.
That subgroup of $R_S$ is trivial.

If there were $B+1$ distinct cosets modulo $H$, fix one representative
per coset. In some $\langle S,x\rangle$, all representatives are
present and their pairwise quotients lie outside $R_S$. They would
give $B+1$ distinct cosets there, contradicting the index bound.

This specializes the inverse-limit method used by Khukhro in the
proof of Corollary 1.3 to a simultaneous bound on index and
derived length. That corollary instead supplies a bound on
Hirsch–Plotkin height in the finite-centralizer case. Establishing
both finite-subgroup bounds from a Chernikov centralizer remains
the missing step for Kourovka Problem 13.6.

Compactness.lean compiles against the admitted target with Lean 4.35.0
at the pinned Mathlib revision and passes lean --trust=0. The two
axiom audits list propext, Classical.choice, and Quot.sound.

Run python3 replay.py in this directory to check the distinction
between the two quantitative bounds in $A_4$. Intersections with the
normal Klein four subgroup give abelian subgroups of index at most
three in every subgroup containing the chosen 3-cycle. Enumeration
finds that the best abelian index in $A_4$ is three. Derived length
zero forces index twelve.

This formalization and finite replay were developed in Codex using
GPT-6 and are shared under CC BY 4.0.

[Khukhro, Corollary 1.3 and its inverse-limit argument](https://arxiv.org/pdf/2505.20999v2) · [Kourovka 13.6](https://arxiv.org/html/1401.0300v52#p532.1) · [Prior reductions](https://github.com/lean4human/L4H-20261217-143527-E165-ChernikovCentralizerVirtualSolubility/issues/2)

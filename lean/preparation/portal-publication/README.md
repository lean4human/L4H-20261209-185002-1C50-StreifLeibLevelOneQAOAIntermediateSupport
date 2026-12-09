# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Streif–Leib’s intermediate-support question for the level-one Quantum Approximate Optimization Algorithm

## Original statement

    Let $B_n=\{0,1\}^n$ index the computational basis of an $n$-qubit system. For a real energy function $E\colon B_n\to\mathbb R$, let $H_P=\operatorname{diag}(E(x))_{x\in B_n}$. Let $H_X=\sum_{j=1}^n X_j$, where $X_j$ flips bit $j$. The level-one Quantum Approximate Optimization Algorithm (QAOA) produces the state
    $$
    |\psi_{E,\beta,\gamma}\rangle=e^{-i\beta H_X}e^{-i\gamma H_P}|+\rangle^{\otimes n},
    \qquad |+\rangle=\frac{|0\rangle+|1\rangle}{\sqrt{2}}.
    $$
    
    For a target set $T\subseteq B_n$, a genuine superposition on $T$ has $\langle x|\psi_{E,\beta,\gamma}\rangle\ne 0$ exactly when $x\in T$. Is it true that for every $n$, $E$, and real $\beta,\gamma$, the output cannot be a genuine superposition on any $T$ with $2<|T|<2^n$?

## Source or original work

    Michael Streif and Martin Leib, Forbidden subspaces for level-1 QAOA and IQP circuits, arXiv:2007.13563v1 (2020). §VI, “More than two target states”, p. 7, opening paragraph and Eqs. (28)–(31). The unrestricted conclusion is stated in §I, p. 2, and restated in §IX, p. 9.

## Definitions and assumptions

    The quantifiers range over $n\in\mathbb N$, arbitrary real diagonal energies $E\colon B_n\to\mathbb R$, both angles in $\mathbb R$, and all target sets $T\subseteq B_n$. The only constraint on $T$ is $2<|T|<2^n$.

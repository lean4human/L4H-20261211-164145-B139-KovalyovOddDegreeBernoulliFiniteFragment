# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kovalyov’s finite-fragment question on the odd-degree Bernoulli inequality

## Original statement

    For every odd natural number $n$, does the finite fragment $\mathsf{T}_2^n$ prove the degree-$n$ generalized Bernoulli inequality?
    $$
    \mathsf{T}_2^n \vdash \forall x>-1\;\forall y>n\;\left((1+x)^y \ge \sum_{k=0}^{n}\binom{y}{k}x^k\right).
    $$
    Equivalently, for each odd $n$, does the displayed inequality hold for all such $x$ and $y$ in every model of $\mathsf{T}_2^n$?

## Source or original work

    Konstantin Kovalyov, arXiv preprint, first version, December 2026, Section Five, Question Five dot Four.

## Definitions and assumptions

    An exponential field consists of a linearly ordered field $F$ and a strictly increasing map $\exp:F\to F$ whose image is exactly the positive elements of $F$ and which satisfies $\exp(u+v)=\exp(u)\exp(v)$ for all $u,v\in F$. For each odd $n$, $\mathsf{T}_2^n$ adds the following bounds to the exponential-field axioms:
    $$
    E_k(u)=\sum_{j=0}^{k}\frac{u^j}{j!},\qquad
    E_k(u)\le \exp(u)\quad\text{for all }u\in F\text{ and every odd }k\le n.
    $$
    For $b>0$, set $b^y=\exp(y\log b)$, where $\log b$ is the unique $z\in F$ with $\exp(z)=b$. For $y\in F$ and $k\in\mathbb N$, set
    $$
    \binom{y}{k}=\frac{1}{k!}\prod_{j=0}^{k-1}(y-j),
    $$
    with the empty product equal to one. In particular, $\binom{y}{0}=1$. The comparison $y>n$ uses the image of $n$ in $F$.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fiebig–Mbirika–Spilker Conjecture 5.2 on Lucas Descent for Even Moduli

## Original statement

    Let $n\in\mathbb Z$ and assume
    $$
    U_{2n}\equiv 0\pmod m,\qquad U_{2n+1}\equiv q^n\pmod m.
    $$
    Must exactly one of the following hold?
    
    1. $U_n\equiv 0\pmod m$.
    2. $U_n\equiv m/2\pmod m$ and $n=c\,e_U(m)/2$ for some odd integer $c$. In this branch $e_U(m)$ is even.

## Source or original work

    Morgan Fiebig, aBa Mbirika, and Jürgen Spilker, Period patterns, entry points, and orders in the Lucas sequences: theory and applications, arXiv:2408.14632v2 (25 December 2024). §5, p. 32, Conjecture 5.2, alternatives (i) and (ii).

## Definitions and assumptions

    Let $p,q$ be nonzero integers with $\gcd(p,q)=1$. Let $m\ge 1$ be an integer, with $p$ and $m$ both even, and assume $\gcd(q,m)=1$. Use the paper's nondegeneracy convention for $U_n=U_n(p,q)$, so the ratio of the roots of $x^2-px+q$ is not a root of unity. For these parameters the degenerate pairs are $(p,q)=(2,1),(-2,1)$.
    
    The Lucas sequence starts with $U_0=0$, $U_1=1$ and satisfies $U_{k+2}=pU_{k+1}-qU_k$. Modulo $m$, negative powers use the inverse of $q$, and $U_{-r}\equiv -U_rq^{-r}\pmod m$ for $r>0$. The entry point $e_U(m)$ is the least positive integer $r$ with $U_r\equiv 0\pmod m$.

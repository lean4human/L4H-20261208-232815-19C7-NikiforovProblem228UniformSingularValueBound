# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nikiforov’s Problem 2.28 on a uniform lower bound for graph singular values

## Original statement

    Is there a real constant $C>0$ such that for every integer $k\ge 3$,
    
    $$
    c_k^\ast>\frac{1}{2\sqrt{k+C}}?
    $$

## Source or original work

    Vladimir Nikiforov, Extrema of graph eigenvalues, arXiv:1502.00359v1, 2 February 2015. §2.6, Problem 2.28, printed and PDF p. 11.

## Definitions and assumptions

    For an $n$-vertex simple graph $G$, let $\lambda_k^\ast(G)$ be the $k$th largest singular value of its adjacency matrix, counted with multiplicity. For each positive integer $k$, set
    
    $$
    c_k^\ast=\sup\left\{\frac{\lambda_k^\ast(G)}{n}: n\ge k,\ G\text{ is a simple graph on }n\text{ vertices}\right\}.
    $$

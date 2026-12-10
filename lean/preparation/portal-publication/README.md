# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alikhani–Brown–Jahari Question 3.1 on real roots of friendship graphs with an even number of triangles

## Original statement

    For every positive even integer $n$, does the domination polynomial $D(F_n,x)$ of the friendship graph $F_n$ have exactly three distinct real zeros?

## Source or original work

    Bilal Ahmad Rather, On roots of domination polynomials for friendship and book graphs, arXiv:2604.08998v2 (2 May 2026). §2, Open Problem 2.6(i), printed and PDF p. 4, restating Alikhani–Brown–Jahari, Question 3.1 (2016). The definitions are in §1, p. 1 and §2, p. 3. Theorem 3.1 appears on pp. 5–6.

## Definitions and assumptions

    All graphs are finite, simple, and undirected. For each integer $n\ge 1$, form $F_n$ from $n$ triangles by identifying one vertex of each triangle to obtain a common hub. The other vertices are all distinct. A set $S\subseteq V(G)$ dominates $G$ if every vertex outside $S$ has a neighbor in $S$. The ordinary domination polynomial counts each dominating set once by its cardinality.
    
    $$D(G,x)=\sum_{\substack{S\subseteq V(G)\\ S\text{ dominates }G}}x^{|S|}.$$

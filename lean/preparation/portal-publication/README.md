# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do the core vertices defined by eccentric subgraph counts lie in one block?

## Original statement

    For each vertex $v\in V(G)$, define its eccentric subgraph number and the set of core vertices by
    $$
    \epsilon_G(v)=\min_{u\in V(G)} f_G(v,u),
    \qquad
    C(G)=\{v\in V(G)\mid \forall w\in V(G),\ \epsilon_G(w)\le \epsilon_G(v)\}.
    $$
    The minimum includes the choice $u=v$. Does every such graph $G$ have a block $B$ with $C(G)\subseteq V(B)$?

## Source or original work

    Dinesh Pandey and Kamal Lochan Patra posed this question in Some new central parts of connected graphs (2021), Question Three dot Thirty-Six on page eleven.

## Definitions and assumptions

    Let $G$ be a nonempty finite simple connected undirected graph. For $v,u\in V(G)$, let $f_G(v,u)$ be the number of connected subgraphs of $G$ containing both $v$ and $u$. Count subgraphs by their vertex and edge sets, including single-vertex subgraphs.
    
    A block of $G$ is an inclusion-maximal connected subgraph with no cut vertex. After deleting any vertex of such a subgraph, any two remaining vertices must still be joined by a path in the remaining subgraph. This convention admits a singleton block and a bridge-edge block.

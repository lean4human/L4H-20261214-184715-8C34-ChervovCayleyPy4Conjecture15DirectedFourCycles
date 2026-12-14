# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    CayleyPy-4 Conjecture 15 for directed consecutive four-cycles

## Original statement

    Let $L,N\in\mathbb N=\{0,1,2,\dots\}$ with $N>4$ and $L+1\le N$. The vertices $V_{L,N}$ of the Schreier coset graph of $S_N/(S_L\times S_{N-L})$ are the binary words of length $N$ with exactly $L$ zeros. Its distinguished word is $c=0^L1^{N-L}$.
    
    Fix a direction $b$ for the action of the cycles on words. A directed edge rotates the letters in one window of four consecutive positions by one place in that direction and leaves the other letters in place. The window has zero-based start $0\le i\le N-4$ and lies wholly within the word. The two conventions for the action on letters give
    $$
    \mathrm{left}\colon abcd\longmapsto bcda,\qquad
    \mathrm{right}\colon abcd\longmapsto dabc .
    $$
    
    Write $d_b(x,y)$ for the shortest directed path length from $x$ to $y$. The paper defines diameter over all ordered pairs of vertices and separately names the eccentricity of the distinguished word. Conjecture 15 uses the term diameter and its setup also specifies a central word. The question below allows either fixed statistic $j$ to cover both readings. The heading of the conjecture specifies the generating set without inverses, so both statistics use directed paths.
    $$
    D_{b,\mathrm{diam}}(L,N)=\max_{x,y\in V_{L,N}} d_b(x,y),\qquad
    D_{b,\mathrm{ecc}}(L,N)=\max_{y\in V_{L,N}}d_b(c,y).
    $$
    
    Set $t=N-(L+1)$. The printed formula for four-cycles has period three and can be written in two branches. The indicator is one for residue two modulo three and zero otherwise.
    $$
    F(L,N)=
    \begin{cases}
    L+t, & 0\le t\le 2,\\
    L\left(2+\left\lfloor\frac{t-3}{3}\right\rfloor\right)
    +\mathbf{1}_{\{t\equiv 2\pmod{3}\}}, & t\ge 3 .
    \end{cases}
    $$
    
    Is there a single choice of direction and statistic for which this formula holds throughout the parameter range?
    $$
    \exists\, (b,j)\in\{\mathrm{left},\mathrm{right}\}\times\{\mathrm{diam},\mathrm{ecc}\},
    \quad \forall\, L,N\in\mathbb{N},\quad
    (N>4\ \land\ L+1\le N)\ \Longrightarrow\ D_{b,j}(L,N)=F(L,N).
    $$

## Source or original work

    A. Chervov et al., CayleyPy-4, 2026 preprint, version one. Conjecture fifteen, consecutive four-cycle clause, page seventy-four.

## Definitions and assumptions

    The generator definition in Section four point two point one gives $N>4$. The printed branches start at $t=0$, giving $L+1\le N$. The four-cycle clause gives no further lower bound on $L$. The range includes $L=0$ by interpreting an empty zero block as having the trivial permutation group. There is no order condition on the two letter counts. The same direction and statistic are used for every pair of parameters.

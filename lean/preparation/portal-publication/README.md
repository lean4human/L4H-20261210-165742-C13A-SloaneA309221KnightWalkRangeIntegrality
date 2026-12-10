# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sloane’s integrality conjecture for the normalized expected range of a knight’s random walk

## Original statement

    Start a knight at the origin of the infinite chessboard $\mathbb{Z}^2$ and choose each move independently and uniformly from the eight legal knight moves. Let $X_j$ be the square occupied after $j$ moves, with $X_0=(0,0)$. Write $E(n)=\mathbb{E}[|\{X_0,X_1,\ldots,X_n\}|]$ for the expected number of distinct squares visited in $n$ moves, including the starting square.
    
    OEIS A309221 sets $a(0)=1$ and defines $a(n)=2^{3n-3}E(n)$ for positive integers $n$. Prove that $a(n)\in\mathbb{Z}$ for every integer $n\ge 1$.

## Source or original work

    N. J. A. Sloane, “Expected number of distinct squares visited by a knight's random walk on an infinite chessboard after n steps, normalized to give an integer.” The On-Line Encyclopedia of Integer Sequences, A309221, August 28, 2019. COMMENTS, second paragraph.

## Definitions and assumptions

    The allowed increments are $(\pm 1,\pm 2)$ and $(\pm 2,\pm 1)$, with all sign combinations allowed. All $8^n$ sequences of $n$ moves have the same probability.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo-four conjecture for the bilateral product in OEIS A381362

## Original statement

    Let $A(x)=\sum_{n\ge 0}a(n)x^n\in\mathbb Z[[x]]$ be the ordinary generating series of OEIS A381362, normalized by $A(0)=1$ and defined by the formal identity
    
    $$
    \frac12=\sum_{j\in\mathbb Z}
      (xA(x))^j\bigl(A(x)^j+x\bigr)^{2j-1}
      \bigl(x^j+A(x)\bigr)^{2j-1}.
    $$
    
    Paul D. Hanna conjectured that for every positive integer $n$,
    
    $$
    a(n)\equiv 2\pmod 4.
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A381362 (entry dated February 21, 2025). The conjecture is in COMMENTS. [OEIS A381362, COMMENTS](https://oeis.org/A381362#:~:text=Conjecture%3A%20for%20n%20%3E%200%2C%20a%28n%29%20%3D%3D%202%20%28mod%204%29.)

## Definitions and assumptions

    Read the individual summands in $\mathbb Q((x))$ and the sum coefficientwise. The term at $j=0$ has $x$-order $0$. A term at $j>0$ has order $j$. For $j=-k<0$ it has order $2k^2$. Therefore for each $N\ge 0$ and $K\ge N$ the coefficient of $x^N$ in the bilateral sum is the coefficient in the finite sum over $-K\le j\le K$. The Lean target requires the congruence for every normalized integer series satisfying that equation.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Consecutive happy prime pairs six apart among the first fifty thousand primes

## Original statement

    Let $S(n)$ be the sum of the squares of the decimal digits of $n$. Call $n$ happy if some iterate of $S$ reaches $1$. Consider consecutive primes $p$ and $p+6$ such that both are happy and $S(p)$ and $S(p+6)$ are both prime.
    
    The $50000$th prime is $611953$. With both endpoints among these first $50000$ primes, the complete list of smaller members consists of the following $36$ values printed in A396234
    
    $2333,3323,12143,21143,21341,23893$
    
    $30097,32303,33023,123401,213223,221233$
    
    $230303,238093,245783,254873,278543,280933$
    
    $289033,300233,302411,302983,304211,312401$
    
    $323003,329083,336397,340121,342101,344963$
    
    $396443,398023,401231,413201,475283,478253$
    
    followed by $482753,566653,574283$. These last three values come from reproducing the search at the program’s stated limit.
    
    For the first pair the orbits are $2333\to31\to10\to1$ and $2339\to103\to10\to1$, with $S(1)=1$. The primes $3301,3307$ are consecutive. The first is happy but the second is not, so $3301$ is excluded.

## Source or original work

    Harry E. Neel supplied the sequence and examples. Amiram Eldar corrected the printed list and supplied the program. The three further values are a reproduction of the stated search.

## Definitions and assumptions

    Require $p+6\le 611953$. The limit counts primes. The iteration is unrestricted in length.

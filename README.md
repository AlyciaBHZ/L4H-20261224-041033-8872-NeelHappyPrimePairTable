# Consecutive happy prime pairs six apart among the first fifty thousand primes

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Consecutive happy primes six apart with prime first iterates

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A396/A396234.seq

Paper 6b2bc1f548baa47a9b8b4aec / 3 / root

SHA-256: 70943bd89cf0ebddb6c1a2046bc6c96cb69ec294bb24d9aeacef622fd3ce28c4

Harry E. Neel, OEIS A396234, revision thirty one, lines two through five, examples on lines ten and twelve, and the computation on line fourteen.

%S A396234 2333,3323,12143,21143,21341,23893,30097,32303,33023,123401,213223,
%T A396234 221233,230303,238093,245783,254873,278543,280933,289033,300233,
%U A396234 302411,302983,304211,312401,323003,329083,336397,340121,342101,344963,396443,398023,401231,413201,475283,478253
%N A396234 Smaller term of pairs of consecutive primes of the form p, p+6 where both primes eventually reach a value of 1 under iteration of the sums of the squares of their digits and the first iteration of both terms are also prime.
%C A396234 Equivalently, consecutive happy sexy primes where both primes produce a second prime.
%C A396234 Conjecture: this sequence has an infinite number of terms.
%C A396234 All terms of this sequence go through a minimum of three iterations before going to the value of 1.
%D A396234 Liz Strachan, Numbers Are Forever, Constable, London, 2014, p. 92.
%e A396234 2333 is a term because it is the smaller of a consecutive sexy prime pair (2333, 2339) where 2333 is a happy prime because 2333 --> 2^2 + 3^2 + 3^2 + 3^2 = 4 + 9 + 9 + 9 = 31 --> 3^2 + 1^2 = 10 --> 1^2 = 1 --> 1^2 = 1, and the first iteration produces the prime number 31. The larger term, p = 2339 is also a happy prime because 2339 --> 2^2 + 3^2 + 3^2 + 9^2 = 103 --> 1^2 + 0^2 + 3^2 = 10 --> 1^2 = 1 --> 1^2 = 1, and the first iteration produces the prime number 103.
%e A396234 Both the smaller and larger term of consecutive sexy prime pairs must be happy primes and both must produce another prime on their first iteration for the smaller term to be a term of this sequence.
%e A396234 The happy sexy prime p=3301 is not a term because the next term (p+6) is not a happy prime.
%e A396234 The smallest terms of prime triples are not terms because the sexy prime pairs are not consecutive primes.
%t A396234 s[n_] := Total[IntegerDigits[n]^2]; happyQ[n_] := NestWhile[s, n, UnsameQ, All] == 1; seq[lim_] := Module[{ps = Prime[Range[lim]], ind}, ind = Position[ps, _?(PrimeQ[s[#]] && happyQ[#] &), 1] // Flatten; ps[[Intersection[-1 + ind[[1 + Position[Differences[ind], 1] // Flatten]], Position[Differences[ps], 6] // Flatten]]]]; seq[50000] (* _Amiram Eldar_, May 22 2026 *)

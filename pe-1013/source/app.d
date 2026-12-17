// Sum 25 Divisors
// https://projecteuler.net/problem=1013

// Sum of (p*q)^4 < 10^15, primes p < q, p ≡ q ≡ 1 (mod 5)

import euler.common : runSolution;
import euler.math : isPrime;

enum ulong limit = 10UL ^^ 15;
enum uint maxProduct = 5_623; // floor of the 4th root of limit - 1

static assert(ulong(maxProduct) ^^ 4 < limit);
static assert(ulong(maxProduct + 1) ^^ 4 >= limit);

auto solve()
{
    import std.algorithm : filter, map, sum, until;
    import std.array : array;
    import std.range : iota;

    auto primes = iota(11u, maxProduct / 11 + 1, 10u)
        .filter!isPrime
        .array;

    return iota(primes.length)
        .map!((i) {
            const p = primes[i];
            return primes[i + 1 .. $]
                .until!(q => q > maxProduct / p)
                .map!(q => (ulong(p) * q) ^^ 4)
                .sum;
        })
        .sum;
}

void main() { runSolution!(solve)(1013); }
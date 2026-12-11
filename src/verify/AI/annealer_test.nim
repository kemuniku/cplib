# verification-helper: PROBLEM https://onlinejudge.u-aizu.ac.jp/problems/ITP1_1_A

import math, random
import cplib/heuristic/annealer

block:
    var sa = initAnnealer(16.0, 1.0)
    doAssert sa.temperature == 16.0
    for (progress, expected) in [(-0.1, 16.0), (0.0, 16.0), (0.25, 8.0),
            (0.5, 4.0), (0.75, 2.0), (1.0, 1.0), (1.1, 1.0)]:
        sa.update(progress)
        doAssert abs(sa.temperature - expected) < 1e-12
    sa.update(0.0)
    doAssert sa.temperature == 16.0

block:
    for (first, last) in [(1e300, 1e-300), (1e-300, 1e300)]:
        var sa = initAnnealer(first, last)
        sa.update(0.5)
        doAssert abs(sa.temperature - 1.0) < 1e-12
        sa.update(1.0)
        doAssert sa.temperature == last
        sa.update(0.0)
        doAssert sa.temperature == first
    var constant = initAnnealer(1e-300, 1e-300)
    constant.update(0.3)
    doAssert constant.temperature == 1e-300
    var rng = initRand(42)
    doAssert not constant.accept(-1, rng)

block:
    var sa = initAnnealer(16.0, 1.0)
    var rng = initRand(12345)
    var reference = rng
    let improvement = 3
    doAssert sa.accept(improvement, rng)
    doAssert not sa.accept(NaN, rng)
    doAssert sa.accept(0.0, 0.5, rng)
    doAssert abs(sa.temperature - 4.0) < 1e-12
    doAssert rng == reference

    var accepted = 0
    for _ in 0..<100:
        let expected = reference.rand(1.0) < exp(-2.0 / 4.0)
        let actual = sa.accept(-2, rng)
        doAssert actual == expected
        if actual: inc accepted
    doAssert 0 < accepted and accepted < 100
    doAssert rng == reference
    doAssert sa.accept(-2.0, 1.0, rng) == (reference.rand(1.0) < exp(-2.0))
    doAssert sa.temperature == 1.0
    doAssert rng == reference

when compileOption("assertions"):
    for invalid in [0.0, -1.0, Inf, NaN]:
        for (first, last) in [(invalid, 1.0), (1.0, invalid)]:
            var rejected = false
            try:
                discard initAnnealer(first, last)
            except AssertionDefect:
                rejected = true
            doAssert rejected

echo "Hello World"

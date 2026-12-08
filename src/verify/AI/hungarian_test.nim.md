---
data:
  _extendedDependsOn:
  - icon: ':heavy_check_mark:'
    path: cplib/graph/hungarian.nim
    title: cplib/graph/hungarian.nim
  - icon: ':heavy_check_mark:'
    path: cplib/graph/hungarian.nim
    title: cplib/graph/hungarian.nim
  _extendedRequiredBy: []
  _extendedVerifiedWith: []
  _isVerificationFailed: false
  _pathExtension: nim
  _verificationStatusIcon: ':heavy_check_mark:'
  attributes:
    PROBLEM: https://onlinejudge.u-aizu.ac.jp/problems/ITP1_1_A
    links:
    - https://onlinejudge.u-aizu.ac.jp/problems/ITP1_1_A
  bundledCode: "Traceback (most recent call last):\n  File \"/home/runner/.local/lib/python3.14/site-packages/onlinejudge_verify/documentation/build.py\"\
    , line 71, in _render_source_code_stat\n    bundled_code = language.bundle(stat.path,\
    \ basedir=basedir, options={'include_paths': [basedir]}).decode()\n          \
    \         ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\
    \  File \"/home/runner/.local/lib/python3.14/site-packages/onlinejudge_verify/languages/nim.py\"\
    , line 86, in bundle\n    raise NotImplementedError\nNotImplementedError\n"
  code: "# verification-helper: PROBLEM https://onlinejudge.u-aizu.ac.jp/problems/ITP1_1_A\n\
    import random\nimport cplib/graph/hungarian\n\nstatic:\n    doAssert sizeof(int)\
    \ == 8\n    doAssert default(MinCostAssignmentResult).cost is int\n    doAssert\
    \ typeof(min_cost_assignment(@[@[1'i64]]).cost) is int\n\n# int64\u5165\u529B\u306F\
    \u5F15\u304D\u7D9A\u304D\u6C4E\u7528\u7D4C\u8DEF\u3067\u53D7\u3051\u53D6\u308A\
    \u3001\u7D50\u679C\u3060\u3051int\u3067\u8FD4\u3059\u3002\ndoAssert min_cost_assignment(@[@[low(int64),\
    \ high(int64)]]).cost == low(int)\ndoAssert min_cost_assignment(@[@[high(int64),\
    \ low(int64)], @[high(int64), low(int64)]]).cost == -1\n\ntype OracleInteger =\
    \ array[4, int]\nconst decimalBase = 1000000000\n\nproc oracleAdd(a: OracleInteger,\
    \ b: int): OracleInteger =\n    result = a\n    var rest = b\n    for i in 0..2:\n\
    \        result[i] += rest mod decimalBase\n        rest = rest div decimalBase\n\
    \    for i in 0..2:\n        var carry = result[i] div decimalBase\n        result[i]\
    \ = result[i] mod decimalBase\n        if result[i] < 0:\n            result[i]\
    \ += decimalBase\n            dec carry\n        result[i + 1] += carry\n\nproc\
    \ oracleValue(x: int): OracleInteger =\n    oracleAdd(default(OracleInteger),\
    \ x)\n\nproc oracleLess(a, b: OracleInteger): bool =\n    for i in countdown(3,\
    \ 0):\n        if a[i] != b[i]: return a[i] < b[i]\n\nproc brute(cost: seq[seq[int]],\
    \ allowed: seq[seq[bool]]): tuple[feasible: bool, cost: OracleInteger] =\n   \
    \ let n = cost.len\n    let m = if n == 0: 0 else: cost[0].len\n    var used =\
    \ newSeq[bool](m)\n    var found = false\n    var best: OracleInteger\n    proc\
    \ enumerate(row: int, total: OracleInteger) =\n        if row == n:\n        \
    \    if not found or oracleLess(total, best): best = total\n            found\
    \ = true\n            return\n        for col in 0..<m:\n            if not used[col]\
    \ and (allowed.len == 0 or allowed[row][col]):\n                used[col] = true\n\
    \                enumerate(row + 1, oracleAdd(total, cost[row][col]))\n      \
    \          used[col] = false\n    enumerate(0, default(OracleInteger))\n    (found,\
    \ best)\n\nproc check(cost: seq[seq[int]], allowed: seq[seq[bool]] = @[]) =\n\
    \    let expected = brute(cost, allowed)\n    let outside = expected.feasible\
    \ and (oracleLess(expected.cost, oracleValue(low(int))) or\n        oracleLess(oracleValue(high(int)),\
    \ expected.cost))\n    var answer: MinCostAssignmentResult\n    var overflowed\
    \ = false\n    try:\n        answer = min_cost_assignment(cost, allowed)\n   \
    \ except OverflowDefect:\n        overflowed = true\n    doAssert overflowed ==\
    \ outside\n    if outside: return\n    doAssert answer.feasible == expected.feasible\n\
    \    if not expected.feasible:\n        doAssert answer.cost == 0 and answer.columnOfRow.len\
    \ == 0\n        return\n    doAssert oracleValue(answer.cost) == expected.cost\n\
    \    doAssert answer.columnOfRow.len == cost.len\n    let m = if cost.len == 0:\
    \ 0 else: cost[0].len\n    var used = newSeq[bool](m)\n    var restored: OracleInteger\n\
    \    for row, col in answer.columnOfRow:\n        doAssert col in 0..<m and not\
    \ used[col]\n        doAssert allowed.len == 0 or allowed[row][col]\n        used[col]\
    \ = true\n        restored = oracleAdd(restored, cost[row][col])\n    doAssert\
    \ restored == expected.cost\n    let repeated = min_cost_assignment(cost, allowed)\n\
    \    doAssert repeated.feasible == answer.feasible and repeated.cost == answer.cost\n\
    \    doAssert repeated.columnOfRow == answer.columnOfRow\n\ntemplate rejectsValueError(body:\
    \ untyped) =\n    block:\n        var rejected = false\n        try: body\n  \
    \      except ValueError: rejected = true\n        doAssert rejected\n\nstatic:\n\
    \    doAssert not compiles(min_cost_assignment(@[@[1.0]]))\n    doAssert not compiles(min_cost_assignment(@[@[1'u64]]))\n\
    \ncheck(@[])\ncheck(@[newSeq[int]()])\ncheck(@[newSeq[int](), newSeq[int]()])\n\
    check(@[@[4, 1, 3], @[2, 0, 5], @[3, 2, 2]])\ncheck(@[@[-4, 2, 3, 0], @[1, -2,\
    \ 5, 3]])\ncheck(@[@[0, 0], @[0, 0], @[0, 0]])\ncheck(@[@[1, 2, 3], @[4, 5, 6]],\
    \ @[@[true, false, false], @[true, false, false]])\ncheck(@[@[1, 9, 8], @[0, 2,\
    \ 3]], @[@[true, true, false], @[true, false, true]])\nrejectsValueError:\n  \
    \  discard min_cost_assignment(@[@[1], @[2, 3]])\nrejectsValueError:\n    discard\
    \ min_cost_assignment(@[@[1, 2]], @[@[true]])\nrejectsValueError:\n    discard\
    \ min_cost_assignment(@[@[1]], @[@[true], @[false]])\nrejectsValueError:\n   \
    \ discard min_cost_assignment(newSeq[seq[int]](), @[@[true]])\ndoAssert min_cost_assignment(@[@[low(int8),\
    \ high(int8)]]).cost == int(low(int8))\ndoAssert min_cost_assignment(@[@[low(int16),\
    \ high(int16)]]).cost == int(low(int16))\ndoAssert min_cost_assignment(@[@[low(int32),\
    \ high(int32)]]).cost == int(low(int32))\ndoAssert min_cost_assignment(@[@[low(int),\
    \ high(int)]]).cost == int(low(int))\n\nlet extremes = @[low(int), low(int) +\
    \ 1, -1, 0, 1, high(int) - 1, high(int)]\nfor a in extremes:\n    check(@[@[a]])\n\
    \    for b in extremes:\n        for c in extremes:\n            for d in extremes:\n\
    \                check(@[@[a, b], @[c, d]])\ncheck(@[@[high(int), low(int)], @[high(int),\
    \ low(int)]])\ncheck(@[@[low(int), 0, 0], @[0, low(int), 0], @[0, 0, high(int)]],\n\
    \      @[@[true, false, false], @[false, true, false], @[false, false, true]])\n\
    check(@[@[high(int), 0, 0], @[0, high(int), 0], @[0, 0, low(int)]],\n      @[@[true,\
    \ false, false], @[false, true, false], @[false, false, true]])\ncheck(@[@[low(int),\
    \ 0, 0, 0], @[0, low(int), 0, 0],\n        @[0, 0, high(int), 0], @[0, 0, 0, high(int)]],\n\
    \      @[@[true, false, false, false], @[false, true, false, false],\n       \
    \ @[false, false, true, false], @[false, false, false, true]])\n\nblock:\n   \
    \ let n = 128\n    var cost = newSeq[seq[int]](n)\n    var allowed = newSeq[seq[bool]](n)\n\
    \    for row in 0..<n:\n        cost[row] = newSeq[int](n)\n        allowed[row]\
    \ = newSeq[bool](n)\n        if row < n - 1:\n            cost[row][row] = low(int)\n\
    \            allowed[row][row] = true\n        let next = (row + 1) mod n\n  \
    \      cost[row][next] = if row mod 2 == 0: high(int) else: low(int)\n       \
    \ allowed[row][next] = true\n    check(cost, allowed)\n    doAssert min_cost_assignment(cost,\
    \ allowed).cost == -64\n\nfor code in 0..<4096:\n    var cost = @[@[0, 0, 0],\
    \ @[0, 0, 0]]\n    var allowed = @[@[false, false, false], @[false, false, false]]\n\
    \    var rest = code\n    for row in 0..<2:\n        for col in 0..<3:\n     \
    \       let digit = rest mod 4\n            rest = rest div 4\n            allowed[row][col]\
    \ = digit != 0\n            cost[row][col] = int(digit - 2)\n    check(cost, allowed)\n\
    \nvar rng = initRand(538)\nfor trial in 0..<5000:\n    let n = rng.rand(1..5)\n\
    \    let m = rng.rand(0..7)\n    var cost = newSeq[seq[int]](n)\n    var allowed\
    \ = newSeq[seq[bool]](n)\n    for row in 0..<n:\n        cost[row] = newSeq[int](m)\n\
    \        allowed[row] = newSeq[bool](m)\n        for col in 0..<m:\n         \
    \   cost[row][col] = if trial mod 3 == 0: extremes[rng.rand(extremes.high)] else:\
    \ int(rng.rand(-100..100))\n            allowed[row][col] = rng.rand(3) != 0\n\
    \    check(cost, if trial mod 2 == 0: allowed else: @[])\n\nblock:\n    var cost\
    \ = @[@[3, 1, 2], @[4, 5, -6]]\n    var allowed = @[@[true, true, true], @[true,\
    \ true, true]]\n    let before = @[@[3, 1, 2], @[4, 5, -6]]\n    let answer =\
    \ min_cost_assignment(cost, allowed)\n    doAssert cost == before and allowed\
    \ == @[@[true, true, true], @[true, true, true]]\n    cost[0][1] = 100\n    allowed[1][2]\
    \ = false\n    doAssert answer.cost == -5 and answer.columnOfRow == @[1, 2]\n\n\
    block:\n    let n = 180\n    let m = 260\n    var cost = newSeq[seq[int]](n)\n\
    \    var allowed = newSeq[seq[bool]](n)\n    for row in 0..<n:\n        cost[row]\
    \ = newSeq[int](m)\n        allowed[row] = newSeq[bool](m)\n        for col in\
    \ 0..<m:\n            cost[row][col] = int(col * col - row)\n            allowed[row][col]\
    \ = true\n    let answer = min_cost_assignment(cost)\n    var expected = 0\n \
    \   for row in 0..<n: expected += int(row * row - row)\n    doAssert answer.feasible\
    \ and answer.cost == expected\n    doAssert min_cost_assignment(cost, allowed).cost\
    \ == expected\n    for row in 0..<n:\n        for col in 0..<m: allowed[row][col]\
    \ = col < n - 1\n    doAssert not min_cost_assignment(cost, allowed).feasible\n\
    \necho \"Hello World\"\n"
  dependsOn:
  - cplib/graph/hungarian.nim
  - cplib/graph/hungarian.nim
  isVerificationFile: true
  path: verify/AI/hungarian_test.nim
  requiredBy: []
  timestamp: '2026-10-11 12:58:31+09:00'
  verificationStatus: TEST_ACCEPTED
  verifiedWith: []
documentation_of: verify/AI/hungarian_test.nim
layout: document
redirect_from:
- /verify/verify/AI/hungarian_test.nim
- /verify/verify/AI/hungarian_test.nim.html
title: verify/AI/hungarian_test.nim
---

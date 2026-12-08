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
    import random, sequtils\nimport cplib/graph/hungarian\n\nvar checked = 0\nproc\
    \ check(c: seq[seq[int32]], a: seq[seq[bool]] = @[], brute = true) =\n    let\
    \ reference = min_cost_assignment_wide(c, a)\n    for backend in [assignmentScalar,\
    \ assignmentSimd]:\n        for vector in [assignmentVectorSse,assignmentVectorAvx2,assignmentVectorAvx512,assignmentVectorAuto]:\n\
    \            if backend == assignmentSimd:\n                if vector == assignmentVectorAvx512\
    \ and not assignment_int32_avx512_available(): continue\n                if vector\
    \ in [assignmentVectorAvx2,assignmentVectorAuto] and not assignment_int32_avx2_available():\
    \ continue\n            let unfused = min_cost_assignment_int32_fast(c,a,backend,assignmentPreferFree,false,false,vector)\n\
    \            let stable = min_cost_assignment_int32_fast(c,a,backend,assignmentStable,vector=vector)\n\
    \            doAssert stable == reference\n            let fast = min_cost_assignment_int32_fast(c,a,backend,vector=vector)\n\
    \            doAssert fast == min_cost_assignment_int32_fast(c,a,assignmentScalar)\n\
    \            if assignment_int32_avx2_available(): doAssert fast == min_cost_assignment(c,a)\n\
    \            let fused = min_cost_assignment_int32_fast(c,a,backend,assignmentPreferFree,true,false,vector)\n\
    \            doAssert fused == unfused\n            doAssert fused.feasible ==\
    \ fast.feasible and fused.cost == fast.cost\n            doAssert fast.feasible\
    \ == reference.feasible and fast.cost == reference.cost\n            doAssert\
    \ fast.columnOfRow.len == reference.columnOfRow.len\n            for answer in\
    \ [stable,unfused,fused,fast]:\n                doAssert answer.feasible == reference.feasible\
    \ and answer.cost == reference.cost\n                doAssert answer.columnOfRow.len\
    \ == reference.columnOfRow.len\n                var total = 0\n              \
    \  var cols: seq[int]\n                for i,j in answer.columnOfRow:\n      \
    \              doAssert j >= 0 and j < c[i].len and j notin cols\n           \
    \         doAssert a.len == 0 or a[i][j]\n                    cols.add(j)\n  \
    \                  total += int(c[i][j])\n                doAssert total == answer.cost\n\
    \    if brute:\n        var found = false\n        var best = high(int)\n    \
    \    let m = if c.len == 0: 0 else: c[0].len\n        var used = newSeq[bool](m)\n\
    \        proc visit(i: int, total: int) =\n            if i == c.len:\n      \
    \          found = true\n                best = min(best, total)\n           \
    \     return\n            for j in 0..<m:\n                if not used[j] and\
    \ (a.len == 0 or a[i][j]):\n                    used[j] = true\n             \
    \       visit(i+1, total + int(c[i][j]))\n                    used[j] = false\n\
    \        visit(0, 0)\n        doAssert found == reference.feasible\n        if\
    \ found: doAssert best == reference.cost\n    inc checked\n\ncheck(@[])\ncheck(@[newSeq[int32]()])\n\
    check(@[@[0'i32], @[0'i32]])\ncheck(@[@[low(int32), high(int32)]])\ncheck(@[@[high(int32),\
    \ low(int32)]])\nlet extremes = @[low(int32), low(int32)+1, -1'i32, 0'i32, 1'i32,\
    \ high(int32)-1, high(int32)]\nfor a in extremes:\n    for b in extremes:\n  \
    \      for c in extremes:\n            for d in extremes:\n                check(@[@[a,b],\
    \ @[c,d]])\nfor code in 0..<4096:\n    var c = @[@[0'i32,0,0], @[0'i32,0,0]]\n\
    \    var a = @[@[false,false,false], @[false,false,false]]\n    var rest = code\n\
    \    for i in 0..<2:\n        for j in 0..<3:\n            let digit = rest mod\
    \ 4\n            rest = rest div 4\n            c[i][j] = int32(digit-2)\n   \
    \         a[i][j] = digit != 0\n    check(c,a)\nvar rng = initRand(538)\nfor trial\
    \ in 0..<5000:\n    let n = rng.rand(0..5)\n    let m = rng.rand(0..8)\n    var\
    \ c = newSeq[seq[int32]](n)\n    var a = newSeq[seq[bool]](n)\n    for i in 0..<n:\n\
    \        c[i] = newSeq[int32](m)\n        a[i] = newSeq[bool](m)\n        for\
    \ j in 0..<m:\n            c[i][j] = if trial mod 3 == 0: extremes[rng.rand(extremes.high)]\
    \ else: int32(rng.rand(-3..3))\n            a[i][j] = rng.rand(3) != 0\n    check(c,\
    \ if trial mod 2 == 0: a else: @[])\nfor m in @[1,2,3,4,7,8,9,31,32,33,127,128,129,260]\
    \ & toSeq(1..65):\n    let n = min(m, 100)\n    for kind in 0..<4:\n        var\
    \ c = newSeq[seq[int32]](n)\n        var a = newSeq[seq[bool]](n)\n        for\
    \ i in 0..<n:\n            c[i] = newSeq[int32](m)\n            a[i] = newSeq[bool](m)\n\
    \            for j in 0..<m:\n                c[i][j] = case kind\n          \
    \          of 0: 0'i32\n                    of 1: int32(j*j-i)\n             \
    \       of 2: extremes[rng.rand(extremes.high)]\n                    else: int32(rng.rand(-1000000..1000000))\n\
    \                a[i][j] = rng.rand(3) != 0\n        check(c, brute=false)\n \
    \       check(c,a,brute=false)\n        for i in 0..<n:\n            for j in\
    \ 0..<m: a[i][j] = j < n-1\n        check(c,a,brute=false)\nblock:\n    let n\
    \ = 128\n    var c = newSeq[seq[int32]](n)\n    var a = newSeq[seq[bool]](n)\n\
    \    for i in 0..<n:\n        c[i] = newSeq[int32](n)\n        a[i] = newSeq[bool](n)\n\
    \        if i < n-1:\n            c[i][i] = low(int32)\n            a[i][i] =\
    \ true\n        let j = (i+1) mod n\n        c[i][j] = if i mod 2 == 0: high(int32)\
    \ else: low(int32)\n        a[i][j] = true\n    check(c,a,brute=false)\ntemplate\
    \ rejects(body: untyped) =\n    block:\n        var rejected = false\n       \
    \ try: body\n        except ValueError: rejected = true\n        doAssert rejected\n\
    rejects: discard min_cost_assignment_int32_fast(@[@[1'i32], @[2'i32,3]])\nrejects:\
    \ discard min_cost_assignment_int32_fast(@[@[1'i32]], @[@[true,false]])\nrejects:\
    \ discard min_cost_assignment_int32_fast(@[@[1'i32]], @[@[true],@[false]])\nrejects:\
    \ discard min_cost_assignment_int32_fast(newSeq[seq[int32]](), @[@[true]])\nrejects:\
    \ discard min_cost_assignment_int32_fast(newSeq[seq[int32]](32768))\nblock:\n\
    \    let c = @[@[3'i32,1,2], @[4'i32,5,-6]]\n    let a = @[@[true,true,true],\
    \ @[true,true,true]]\n    discard min_cost_assignment_int32_fast(c,a,assignmentScalar)\n\
    \    doAssert c == @[@[3'i32,1,2], @[4'i32,5,-6]] and a == @[@[true,true,true],\
    \ @[true,true,true]]\nfor trial in 0..<200:\n    let n = rng.rand(6..60)\n   \
    \ let m = rng.rand(n..n+30)\n    var c = newSeq[seq[int32]](n)\n    var a = newSeq[seq[bool]](n)\n\
    \    for i in 0..<n:\n        c[i] = newSeq[int32](m)\n        a[i] = newSeq[bool](m)\n\
    \        for j in 0..<m:\n            c[i][j] = if trial mod 3 == 0: extremes[rng.rand(extremes.high)]\
    \ else: int32(rng.rand(int(low(int32))..int(high(int32))))\n            a[i][j]\
    \ = rng.rand(100) < trial mod 101\n    check(c, if trial mod 2 == 0: a else: @[],\
    \ brute=false)\nfor kind in 0..1:\n    for masked in [false,true]:\n        let\
    \ n = 64\n        var c = newSeq[seq[int32]](n)\n        var a = newSeq[seq[bool]](if\
    \ masked: n else: 0)\n        for i in 0..<n:\n            c[i] = newSeq[int32](n)\n\
    \            if masked: a[i] = newSeqWith(n,true)\n            for j in 0..<n:\n\
    \                c[i][j] = if kind == 0: int32(j) else: (if j < n div 2 or (i\
    \ < n div 2 and j == n div 2+i): 0'i32 else: 1'i32)\n        check(c,a,brute=false)\n\
    block:\n    let c = @[@[low(int32),high(int32)]]\n    let expected = min_cost_assignment_int32_fast(c,backend=assignmentScalar)\n\
    \    if assignment_int32_avx2_available():\n        doAssert min_cost_assignment_int32_avx2(c)\
    \ == expected\n        doAssert min_cost_assignment_int32_fast(c) == expected\n\
    \        doAssert assignment_int32_vector_backend(assignmentVectorAvx2) == assignmentVectorAvx2\n\
    \        doAssert assignment_int32_vector_backend(assignmentVectorAuto) == (if\
    \ assignment_int32_avx512_available(): assignmentVectorAvx512 else: assignmentVectorAvx2)\n\
    \    else:\n        rejects: discard min_cost_assignment_int32_avx2(c)\n     \
    \   rejects: discard min_cost_assignment_int32_fast(c)\n        rejects: discard\
    \ min_cost_assignment_int32_fast(newSeq[seq[int32]]())\n        rejects: discard\
    \ assignment_int32_vector_backend(assignmentVectorAuto)\n    if assignment_int32_avx512_available():\n\
    \        doAssert min_cost_assignment_int32_avx512(c) == expected\n        doAssert\
    \ assignment_int32_vector_backend(assignmentVectorAvx512) == assignmentVectorAvx512\n\
    \    else:\n        rejects: discard min_cost_assignment_int32_avx512(c)\n   \
    \     rejects: discard assignment_int32_vector_backend(assignmentVectorAvx512)\n\
    when defined(hungarianDisableAvx512) or defined(hungarianForceScalar) or defined(hungarianDisableAvx2):\n\
    \    doAssert not assignment_int32_avx512_available()\nwhen defined(hungarianDisableAvx2)\
    \ or defined(hungarianForceScalar):\n    doAssert not assignment_int32_avx2_available()\n\
    echo \"Hello World\"\nstderr.writeLine(\"cases=\",checked,\" sse=\",assignment_int32_simd_available(),\"\
    \ avx2=\",assignment_int32_avx2_available(),\" avx512=\",assignment_int32_avx512_available())\n"
  dependsOn:
  - cplib/graph/hungarian.nim
  - cplib/graph/hungarian.nim
  isVerificationFile: true
  path: verify/AI/hungarian_simd_test.nim
  requiredBy: []
  timestamp: '2026-10-11 12:58:31+09:00'
  verificationStatus: TEST_ACCEPTED
  verifiedWith: []
documentation_of: verify/AI/hungarian_simd_test.nim
layout: document
redirect_from:
- /verify/verify/AI/hungarian_simd_test.nim
- /verify/verify/AI/hungarian_simd_test.nim.html
title: verify/AI/hungarian_simd_test.nim
---

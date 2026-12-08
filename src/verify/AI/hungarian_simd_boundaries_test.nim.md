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
    import cplib/graph/hungarian\nvar cases = 0\nfor m in [65538,65539]:\n    for\
    \ nearHigh in [false,true]:\n        var c = newSeq[seq[int32]](3)\n        var\
    \ a = newSeq[seq[bool]](3)\n        let base = if nearHigh: high(int32)-3 else:\
    \ low(int32)\n        for i in 0..<3:\n            c[i] = newSeq[int32](m)\n \
    \           a[i] = newSeq[bool](m)\n            for j in 0..<m: c[i][j] = base+3\n\
    \            let col = m-3+i\n            c[i][col] = base\n            a[i][col]\
    \ = true\n        for masked in [false,true]:\n            let mask = if masked:\
    \ a else: newSeq[seq[bool]]()\n            let expected = min_cost_assignment_wide(c,mask)\n\
    \            doAssert expected.cost == 3*int(base)\n            for backend in\
    \ [assignmentScalar,assignmentSimd]:\n                for stable in [false,true]:\n\
    \                    for vector in [assignmentVectorSse,assignmentVectorAvx2,assignmentVectorAvx512,assignmentVectorAuto]:\n\
    \                        if backend == assignmentSimd:\n                     \
    \       if vector == assignmentVectorAvx512 and not assignment_int32_avx512_available():\
    \ continue\n                            if vector in [assignmentVectorAvx2,assignmentVectorAuto]\
    \ and not assignment_int32_avx2_available(): continue\n                      \
    \  let answer = min_cost_assignment_int32_fast(c,mask,backend,\n             \
    \               if stable: assignmentStable else: assignmentPreferFree, vector=vector)\n\
    \                        doAssert answer == expected\n                       \
    \ doAssert answer.columnOfRow == @[m-3,m-2,m-1]\n            inc cases\nblock:\n\
    \    let c = @[@[0'i32,0,0],@[0'i32,1,1],@[1'i32,0,0]]\n    let old = min_cost_assignment_wide(c)\n\
    \    let fast = min_cost_assignment_int32_fast(c,backend=assignmentScalar)\n \
    \   if assignment_int32_avx2_available(): doAssert min_cost_assignment(c) == fast\n\
    \    doAssert old.cost == 0 and fast.cost == 0\n    doAssert old.columnOfRow ==\
    \ @[1,0,2]\n    doAssert fast.columnOfRow == @[2,0,1]\n    doAssert min_cost_assignment_int32_fast(c,backend=assignmentScalar,tieBreak=assignmentStable)\
    \ == old\n    stderr.writeLine(\"tie example: old=\",old.columnOfRow,\" fast=\"\
    ,fast.columnOfRow)\necho \"Hello World\"\nstderr.writeLine(\"wide-column/offset\
    \ cases=\",cases)\n"
  dependsOn:
  - cplib/graph/hungarian.nim
  - cplib/graph/hungarian.nim
  isVerificationFile: true
  path: verify/AI/hungarian_simd_boundaries_test.nim
  requiredBy: []
  timestamp: '2026-10-11 12:58:31+09:00'
  verificationStatus: TEST_ACCEPTED
  verifiedWith: []
documentation_of: verify/AI/hungarian_simd_boundaries_test.nim
layout: document
redirect_from:
- /verify/verify/AI/hungarian_simd_boundaries_test.nim
- /verify/verify/AI/hungarian_simd_boundaries_test.nim.html
title: verify/AI/hungarian_simd_boundaries_test.nim
---

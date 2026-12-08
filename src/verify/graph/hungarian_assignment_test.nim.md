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
    PROBLEM: https://judge.yosupo.jp/problem/assignment
    links:
    - https://judge.yosupo.jp/problem/assignment
  bundledCode: "Traceback (most recent call last):\n  File \"/home/runner/.local/lib/python3.14/site-packages/onlinejudge_verify/documentation/build.py\"\
    , line 71, in _render_source_code_stat\n    bundled_code = language.bundle(stat.path,\
    \ basedir=basedir, options={'include_paths': [basedir]}).decode()\n          \
    \         ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\
    \  File \"/home/runner/.local/lib/python3.14/site-packages/onlinejudge_verify/languages/nim.py\"\
    , line 86, in bundle\n    raise NotImplementedError\nNotImplementedError\n"
  code: "# verification-helper: PROBLEM https://judge.yosupo.jp/problem/assignment\n\
    import strutils, sequtils\nimport cplib/graph/hungarian\n\nlet n = stdin.readLine.parseInt\n\
    var cost = newSeq[seq[int32]](n)\nfor row in 0..<n:\n    cost[row] = stdin.readLine.splitWhitespace.mapIt(int32(parseBiggestInt(it)))\n\
    let answer = min_cost_assignment(cost)\ndoAssert answer.feasible\necho answer.cost\n\
    echo answer.columnOfRow.mapIt($it).join(\" \")\n"
  dependsOn:
  - cplib/graph/hungarian.nim
  - cplib/graph/hungarian.nim
  isVerificationFile: true
  path: verify/graph/hungarian_assignment_test.nim
  requiredBy: []
  timestamp: '2026-10-11 12:58:31+09:00'
  verificationStatus: TEST_ACCEPTED
  verifiedWith: []
documentation_of: verify/graph/hungarian_assignment_test.nim
layout: document
redirect_from:
- /verify/verify/graph/hungarian_assignment_test.nim
- /verify/verify/graph/hungarian_assignment_test.nim.html
title: verify/graph/hungarian_assignment_test.nim
---

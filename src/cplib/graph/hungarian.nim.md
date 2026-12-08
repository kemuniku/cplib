---
data:
  _extendedDependsOn: []
  _extendedRequiredBy: []
  _extendedVerifiedWith:
  - icon: ':heavy_check_mark:'
    path: verify/AI/hungarian_simd_boundaries_test.nim
    title: verify/AI/hungarian_simd_boundaries_test.nim
  - icon: ':heavy_check_mark:'
    path: verify/AI/hungarian_simd_boundaries_test.nim
    title: verify/AI/hungarian_simd_boundaries_test.nim
  - icon: ':heavy_check_mark:'
    path: verify/AI/hungarian_simd_test.nim
    title: verify/AI/hungarian_simd_test.nim
  - icon: ':heavy_check_mark:'
    path: verify/AI/hungarian_simd_test.nim
    title: verify/AI/hungarian_simd_test.nim
  - icon: ':heavy_check_mark:'
    path: verify/AI/hungarian_test.nim
    title: verify/AI/hungarian_test.nim
  - icon: ':heavy_check_mark:'
    path: verify/AI/hungarian_test.nim
    title: verify/AI/hungarian_test.nim
  - icon: ':heavy_check_mark:'
    path: verify/graph/hungarian_assignment_test.nim
    title: verify/graph/hungarian_assignment_test.nim
  - icon: ':heavy_check_mark:'
    path: verify/graph/hungarian_assignment_test.nim
    title: verify/graph/hungarian_assignment_test.nim
  _isVerificationFailed: false
  _pathExtension: nim
  _verificationStatusIcon: ':heavy_check_mark:'
  attributes:
    links: []
  bundledCode: "Traceback (most recent call last):\n  File \"/home/runner/.local/lib/python3.14/site-packages/onlinejudge_verify/documentation/build.py\"\
    , line 71, in _render_source_code_stat\n    bundled_code = language.bundle(stat.path,\
    \ basedir=basedir, options={'include_paths': [basedir]}).decode()\n          \
    \         ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\
    \  File \"/home/runner/.local/lib/python3.14/site-packages/onlinejudge_verify/languages/nim.py\"\
    , line 86, in bundle\n    raise NotImplementedError\nNotImplementedError\n"
  code: "when not declared CPLIB_GRAPH_HUNGARIAN:\n    const CPLIB_GRAPH_HUNGARIAN*\
    \ = 1\n    when sizeof(int) != 8:\n        {.error: \"Hungarian assignment requires\
    \ a 64-bit Nim int\".}\n\n    type\n        MinCostAssignmentResult* = object\n\
    \            feasible*: bool\n            cost*: int\n            columnOfRow*:\
    \ seq[int]\n        AssignmentWide = object\n            hi, lo: uint64\n\n  \
    \  proc assignmentWide(x: int): AssignmentWide {.inline.} =\n        ## 64bit\u306E\
    int\u30922\u306E\u88DC\u6570\u306E128\u30D3\u30C3\u30C8\u8868\u73FE\u3078\u62E1\
    \u5F35\u3059\u308B\u3002\n        AssignmentWide(hi: (if x < 0: high(uint64) else:\
    \ 0'u64), lo: cast[uint64](x))\n\n    proc `+`(a, b: AssignmentWide): AssignmentWide\
    \ {.inline.} =\n        ## \u4E0B\u4F4D\u6841\u306E\u6841\u4E0A\u304C\u308A\u3092\
    \u4E0A\u4F4D\u6841\u3078\u52A0\u3048\u308B\u3002\n        result.lo = a.lo + b.lo\n\
    \        result.hi = a.hi + b.hi + uint64(result.lo < a.lo)\n\n    proc `-`(a,\
    \ b: AssignmentWide): AssignmentWide {.inline.} =\n        ## \u4E0B\u4F4D\u6841\
    \u306E\u501F\u308A\u3092\u4E0A\u4F4D\u6841\u304B\u3089\u5F15\u304F\u3002\n   \
    \     result.lo = a.lo - b.lo\n        result.hi = a.hi - b.hi - uint64(a.lo <\
    \ b.lo)\n\n    proc `<`(a, b: AssignmentWide): bool {.inline.} =\n        ## \u4E0A\
    \u4F4D\u6841\u3092\u7B26\u53F7\u4ED8\u304D\u3001\u4E0B\u4F4D\u6841\u3092\u7B26\
    \u53F7\u306A\u3057\u3068\u3057\u3066\u6BD4\u8F03\u3059\u308B\u3002\n        if\
    \ a.hi != b.hi: cast[int](a.hi) < cast[int](b.hi)\n        else: a.lo < b.lo\n\
    \n    proc assignmentInt(x: AssignmentWide): int =\n        ## \u6700\u7D42\u8CBB\
    \u7528\u306E\u7BC4\u56F2\u3092\u691C\u67FB\u3059\u308B\u3002release/danger\u3067\
    \u3082\u7BC4\u56F2\u5916\u306FOverflowDefect\u3002\n        if not ((x.hi == 0\
    \ and x.lo <= uint64(high(int))) or\n                (x.hi == high(uint64) and\
    \ x.lo >= (1'u64 shl 63))):\n            raise newException(OverflowDefect, \"\
    assignment cost does not fit int\")\n        cast[int](x.lo)\n\n    proc min_cost_assignment_wide*[T:\
    \ SomeSignedInt](cost: openArray[seq[T]], allowed: openArray[seq[bool]] = []):\
    \ MinCostAssignmentResult =\n        ## \u6574\u6570\u77E9\u5F62N\xD7M\u884C\u5217\
    \u306E\u6700\u5C0F\u8CBB\u7528\u5B8C\u5168\u884C\u5272\u5F53\u3092Hungarian\u6CD5\
    \u3067\u6C42\u3081\u308B\u3002\u6642\u9593O(N\xB2M)\u3001\u8FFD\u52A0\u9818\u57DF\
    O(N+M)\u3002\n        ## \u5168\u884C\u3092\u76F8\u7570\u306A\u308B\u5217\u3078\
    \u5272\u308A\u5F53\u3066\u30010\u59CB\u307E\u308A\u306EcolumnOfRow\u3068int\u306E\
    cost\u3092\u8FD4\u3059\u3002\u8CA0\u8CBB\u7528\u30FB\u540C\u8CBB\u7528\u53EF\u3002\
    \n        ## allowed\u3092\u7701\u7565\u3059\u308B\u3068\u5168\u8FBA\u3092\u8A31\
    \u53EF\u3059\u308B\u3002\u6307\u5B9A\u6642\u306F\u540C\u3058\u5F62\u3067true\u306E\
    \u8FBA\u3060\u3051\u3092\u4F7F\u3046\u3002INF\u5024\u306F\u4F7F\u308F\u306A\u3044\
    \u3002\n        ## N>M\u3084\u8A31\u53EF\u8FBA\u306B\u5B8C\u5168\u5272\u5F53\u304C\
    \u306A\u3044\u5834\u5408\u306Ffeasible=false\u3001cost=0\u3001columnOfRow\u306F\
    \u7A7A\u3002\n        ## \u7A7A\u884C\u5217\u306F\u8CBB\u75280\u306E\u5B9F\u884C\
    \u53EF\u80FD\u89E3\u3002\u4E0D\u63C3\u3044\u306A\u884C\u5217\u30FB\u8A31\u53EF\
    \u884C\u5217\u306FValueError\u3002\u5165\u529B\u306F\u5909\u66F4\u3057\u306A\u3044\
    \u3002\n        ## T\u306F\u7B26\u53F7\u4ED8\u304D64\u30D3\u30C3\u30C8\u4EE5\u4E0B\
    \u3001N\u22642\xB3\xB9\u22121\u3001N,M<high(int)\u3002\u6700\u9069\u8CBB\u7528\
    \u304Cint\u306B\u53CE\u307E\u3089\u306A\u3051\u308C\u3070OverflowDefect\u3002\n\
    \        ## \u4E2D\u9593\u6F14\u7B97\u306F2\u500B\u306Euint64\u306B\u3088\u308B\
    \u7B26\u53F7\u4ED8\u304D128\u30D3\u30C3\u30C8\u3067\u3001\u8CBB\u7528\u5DEE\u30FB\
    \u30DD\u30C6\u30F3\u30B7\u30E3\u30EB\u30FB\u7DCF\u548C\u306Eint\u6EA2\u308C\u3092\
    \u907F\u3051\u308B\u3002\n        ## \u4EA4\u4E92\u9053\u306F\u9AD8\u3005N\u884C\
    \u3092\u901A\u308B\u3002\u5404\u5897\u52A0\u306E\u8DDD\u96E2\u306FO(N\xB72\u2076\
    \xB3)\u3001N\u56DE\u306E\u66F4\u65B0\u3092\u542B\u3081\u3066\u3082\u4E2D\u9593\
    \u5024\u306FO(N\xB2\xB72\u2076\xB3)\u3002\n        ## \u4E0A\u8A18N\u306E\u5236\
    \u7D04\u3067128\u30D3\u30C3\u30C8\u306B\u53CE\u307E\u308A\u3001\u7DCF\u548C\u306F\
    N\xB72\u2076\xB3\u4EE5\u4E0B\u3002\u7B26\u53F7\u306A\u3057\u6841\u306E\u52A0\u6E1B\
    \u7B97\u306F\u6841\u4E0A\u304C\u308A/\u501F\u308A\u3092\u51E6\u7406\u3059\u308B\
    \u3002\n        ## \u5404\u5897\u52A0\u3067\u672A\u8A2A\u554F\u5217\u3078\u306E\
    \u6700\u77ED\u8DEF\u306E\u4F59\u88D5\u3092\u66F4\u65B0\u3057\u3001\u6700\u5C0F\
    \u4F59\u88D5\u3060\u3051\u53CC\u5BFE\u5909\u6570\u3092\u52D5\u304B\u3059\u3002\
    \u7B49\u53F7\u8FBA\u3067\u5897\u52A0\u3059\u308B\u305F\u3081\u6700\u9069\u3002\
    \n        let n = cost.len\n        let m = if n == 0: 0 else: cost[0].len\n \
    \       if n > int(high(int32)) or n == high(int) or m == high(int):\n       \
    \     raise newException(ValueError, \"assignment dimensions are too large\")\n\
    \        for row in cost:\n            if row.len != m:\n                raise\
    \ newException(ValueError, \"cost matrix must be rectangular\")\n        if allowed.len\
    \ != 0:\n            if allowed.len != n:\n                raise newException(ValueError,\
    \ \"allowed matrix must have the same shape\")\n            for row in allowed:\n\
    \                if row.len != m:\n                    raise newException(ValueError,\
    \ \"allowed matrix must have the same shape\")\n        if n == 0:\n         \
    \   result.feasible = true\n            return\n        if n > m:\n          \
    \  return\n\n        var u = newSeq[AssignmentWide](n + 1)\n        var v = newSeq[AssignmentWide](m\
    \ + 1)\n        var p = newSeq[int](m + 1)\n        var way = newSeq[int](m +\
    \ 1)\n        var slack = newSeq[AssignmentWide](m + 1)\n        var reached =\
    \ newSeq[bool](m + 1)\n        var used = newSeq[bool](m + 1)\n        for i in\
    \ 1..n:\n            p[0] = i\n            for j in 0..m:\n                reached[j]\
    \ = false\n                used[j] = false\n            var j0 = 0\n         \
    \   while true:\n                used[j0] = true\n                let i0 = p[j0]\n\
    \                var next = 0\n                var delta: AssignmentWide\n   \
    \             for j in 1..m:\n                    if used[j]: continue\n     \
    \               if allowed.len == 0 or allowed[i0 - 1][j - 1]:\n             \
    \           let reduced = assignmentWide(int(cost[i0 - 1][j - 1])) - u[i0] - v[j]\n\
    \                        if not reached[j] or reduced < slack[j]:\n          \
    \                  reached[j] = true\n                            slack[j] = reduced\n\
    \                            way[j] = j0\n                    if reached[j] and\
    \ (next == 0 or slack[j] < delta):\n                        delta = slack[j]\n\
    \                        next = j\n                if next == 0:\n           \
    \         return\n                for j in 0..m:\n                    if used[j]:\n\
    \                        u[p[j]] = u[p[j]] + delta\n                        if\
    \ j != 0: v[j] = v[j] - delta\n                    elif reached[j]:\n        \
    \                slack[j] = slack[j] - delta\n                j0 = next\n    \
    \            if p[j0] == 0: break\n            while j0 != 0:\n              \
    \  let previous = way[j0]\n                p[j0] = p[previous]\n             \
    \   j0 = previous\n\n        result.columnOfRow = newSeq[int](n)\n        var\
    \ total: AssignmentWide\n        for j in 1..m:\n            if p[j] != 0:\n \
    \               result.columnOfRow[p[j] - 1] = j - 1\n                total =\
    \ total + assignmentWide(int(cost[p[j] - 1][j - 1]))\n        result.cost = assignmentInt(total)\n\
    \        result.feasible = true\n\n    type AssignmentInt32Backend* = enum\n \
    \       assignmentScalar, assignmentSimd\n\n    when defined(hungarianAutoVectorize):\n\
    \        {.passC: \"-DCPLIB_ASSIGN_AUTO_VECTORIZE\".}\n    when defined(hungarianForceScalar):\n\
    \        {.passC: \"-DCPLIB_ASSIGN_FORCE_SCALAR\".}\n    type AssignmentInt32TieBreak*\
    \ = enum\n        assignmentStable, assignmentPreferFree\n\n    type AssignmentInt32Vector*\
    \ = enum\n        assignmentVectorSse, assignmentVectorAvx512, assignmentVectorAuto,\
    \ assignmentVectorAvx2\n\n    when defined(hungarianDisableAvx2):\n        {.passC:\
    \ \"-DCPLIB_FAST_NO_AVX2\".}\n    when defined(hungarianDisableAvx512):\n    \
    \    {.passC: \"-DCPLIB_FAST_NO_AVX512\".}\n    when defined(hungarianFastStats):\n\
    \        {.passC: \"-DCPLIB_FAST_STATS\".}\n    {.emit: \"\"\"#include <stdint.h>\n\
    #include <limits.h>\n/* Nim int\u306EFFI\u914D\u5217\u3068\u56FA\u5B9A\u5E45SIMD\u30EC\
    \u30FC\u30F3\u306E\u5E45\u3092\u4E00\u81F4\u3055\u305B\u308B\u3002 */\ntypedef\
    \ char cplib_assignment_int_must_be_64[(sizeof(NI) == sizeof(int64_t)) ? 1 : -1];\n\
    #if (defined(__x86_64__) || defined(__i386__)) && (defined(__GNUC__) || defined(__clang__))\
    \ && !defined(CPLIB_ASSIGN_FORCE_SCALAR)\n#include <immintrin.h>\n#include <cpuid.h>\n\
    #define CPLIB_FAST_SSE 1\n#endif\n#if defined(__GNUC__) && !defined(__clang__)\
    \ && !defined(CPLIB_ASSIGN_AUTO_VECTORIZE)\n#define CPLIB_FAST_SCALAR __attribute__((optimize(\"\
    no-tree-vectorize\"),noinline))\n#else\n#define CPLIB_FAST_SCALAR\n#endif\nstatic\
    \ int cplib_fast_has_sse(void) {\n#if defined(CPLIB_FAST_SSE)\n    return __builtin_cpu_supports(\"\
    sse4.2\") != 0;\n#else\n    return 0;\n#endif\n}\n/* AVX2\u306ECPU\u6A5F\u80FD\
    \u3068XMM/YMM\u306EOS\u4FDD\u5B58\u5BFE\u5FDC\u3092\u8ABF\u3079\u308B\u3002 */\n\
    static int cplib_fast_has_avx2(void) {\n#if defined(CPLIB_FAST_SSE) && !defined(CPLIB_FAST_NO_AVX2)\n\
    \    unsigned a,b,c,d,lo,hi;\n    if (!__get_cpuid(1,&a,&b,&c,&d) || (c & ((1u<<26)|(1u<<27)|(1u<<28)))\
    \ != ((1u<<26)|(1u<<27)|(1u<<28))) return 0;\n    __asm__ volatile(\"xgetbv\"\
    \ : \"=a\"(lo), \"=d\"(hi) : \"c\"(0));\n    if ((lo & 0x6) != 0x6) return 0;\n\
    \    if (!__get_cpuid_count(7,0,&a,&b,&c,&d)) return 0;\n    return (b & (1u<<5))\
    \ != 0;\n#else\n    return 0;\n#endif\n}\n/* AVX\u547D\u4EE4\u3092\u5B9F\u884C\
    \u305B\u305A\u306BCPU\u6A5F\u80FD\u3068OS\u306EXCR0\u3092\u691C\u67FB\u3059\u308B\
    \u3002 */\nstatic int cplib_fast_has_avx512(void) {\n#if defined(CPLIB_FAST_SSE)\
    \ && !defined(CPLIB_FAST_NO_AVX512) && !defined(CPLIB_FAST_NO_AVX2)\n    unsigned\
    \ a,b,c,d,lo,hi;\n    if (!__get_cpuid(1,&a,&b,&c,&d) || (c & ((1u<<26)|(1u<<27)|(1u<<28)))\
    \ != ((1u<<26)|(1u<<27)|(1u<<28))) return 0;\n    __asm__ volatile(\"xgetbv\"\
    \ : \"=a\"(lo), \"=d\"(hi) : \"c\"(0));\n    if ((lo & 0xe6) != 0xe6) return 0;\n\
    \    if (!__get_cpuid_count(7,0,&a,&b,&c,&d)) return 0;\n    return (b & ((1u<<5)|(1u<<16)))\
    \ == ((1u<<5)|(1u<<16));\n#else\n    return 0;\n#endif\n}\n/* \u672A\u8A2A\u554F\
    \u5217\u3092\u7DE9\u548C\u3057\u3001\u540C\u5024\u306A\u3089\u6700\u5C0F\u5217\
    \u756A\u53F7\u306Eargmin\u3092\u8FD4\u3059\u3002 */\nstatic CPLIB_FAST_SCALAR\
    \ int64_t cplib_fast_scalar(\n    const int32_t *cost, const void *allowedData,\
    \ int64_t m,\n    int64_t ui, const int64_t *v, const int64_t *used, const int64_t\
    \ *p, int preferFree,\n    int64_t *slack, int64_t *way, int64_t j0, int64_t *delta)\
    \ {\n    const unsigned char *allowed = (const unsigned char*)allowedData;\n \
    \   int64_t best = INT64_MAX, next = 0;\n    for (int64_t j = 1; j <= m; ++j)\
    \ {\n        if (used[j]) continue;\n        if (!allowed || allowed[j-1]) {\n\
    \            int64_t reduced = ((int64_t)cost[j-1] + INT64_C(2147483648)) - ui\
    \ - v[j];\n            if (reduced < slack[j]) { slack[j] = reduced; way[j] =\
    \ j0; }\n        }\n        if (slack[j] < best || (preferFree && next && slack[j]\
    \ == best && p[next] && !p[j])) { best = slack[j]; next = j; }\n    }\n    *delta\
    \ = best;\n    return next;\n}\n#if defined(CPLIB_FAST_SSE)\n/* 64\u30D3\u30C3\
    \u30C82\u5217\u305A\u3064\u7DE9\u548C\u30FBway\u66F4\u65B0\u30FBargmin\u3092\u5B9F\
    \u884C\u3059\u308B\u3002\u672B\u5C3E\u306F\u30B9\u30AB\u30E9\u30FC\u51E6\u7406\
    \u3002 */\n__attribute__((target(\"sse4.2\"),noinline))\nstatic int64_t cplib_fast_sse(\n\
    \    const int32_t *cost, const void *allowedData, int64_t m,\n    int64_t ui,\
    \ const int64_t *v, const int64_t *used, const int64_t *p, int preferFree,\n \
    \   int64_t *slack, int64_t *way, int64_t j0, int64_t *delta) {\n    const unsigned\
    \ char *allowed = (const unsigned char*)allowedData;\n    const __m128i inf =\
    \ _mm_set1_epi64x(INT64_MAX), zero = _mm_setzero_si128();\n    const __m128i offset\
    \ = _mm_set1_epi64x(INT64_C(2147483648) - ui);\n    const __m128i prev = _mm_set1_epi64x(j0);\n\
    \    __m128i best = inf, indices = zero, bestFree = zero;\n    int64_t j = 1;\n\
    \    for (; j + 1 <= m; j += 2) {\n        __m128i active = _mm_cmpeq_epi64(_mm_loadu_si128((const\
    \ __m128i*)(used+j)), zero);\n        __m128i edge = allowed ? _mm_set_epi64x(allowed[j]\
    \ ? -1LL : 0LL, allowed[j-1] ? -1LL : 0LL) : _mm_set1_epi64x(-1LL);\n        __m128i\
    \ c = _mm_cvtepi32_epi64(_mm_loadl_epi64((const __m128i*)(cost+j-1)));\n     \
    \   __m128i reduced = _mm_sub_epi64(_mm_add_epi64(c, offset), _mm_loadu_si128((const\
    \ __m128i*)(v+j)));\n        __m128i old = _mm_loadu_si128((const __m128i*)(slack+j));\n\
    \        __m128i improve = _mm_and_si128(_mm_and_si128(active, edge), _mm_cmpgt_epi64(old,\
    \ reduced));\n        __m128i value = _mm_blendv_epi8(old, reduced, improve);\n\
    \        _mm_storeu_si128((__m128i*)(slack+j), value);\n        __m128i oldway\
    \ = _mm_loadu_si128((const __m128i*)(way+j));\n        _mm_storeu_si128((__m128i*)(way+j),\
    \ _mm_blendv_epi8(oldway, prev, improve));\n        __m128i freeCol = _mm_cmpeq_epi64(_mm_loadu_si128((const\
    \ __m128i*)(p+j)), zero);\n        __m128i better = _mm_cmpgt_epi64(best, value);\n\
    \        if (preferFree) better = _mm_or_si128(better, _mm_and_si128(_mm_cmpeq_epi64(best,\
    \ value), _mm_andnot_si128(bestFree, freeCol)));\n        better = _mm_and_si128(active,\
    \ _mm_andnot_si128(_mm_cmpeq_epi64(value, inf), better));\n        bestFree =\
    \ _mm_blendv_epi8(bestFree, freeCol, better);\n        best = _mm_blendv_epi8(best,\
    \ value, better);\n        indices = _mm_blendv_epi8(indices, _mm_set_epi64x(j+1,\
    \ j), better);\n    }\n    int64_t b[2], ix[2];\n    _mm_storeu_si128((__m128i*)b,\
    \ best); _mm_storeu_si128((__m128i*)ix, indices);\n    int64_t next = ix[0], value\
    \ = b[0];\n    if (b[1] < value || (b[1] == value && ix[1] && (!next || (preferFree\
    \ && p[next] && !p[ix[1]]) || ((!preferFree || (!p[next] == !p[ix[1]])) && ix[1]\
    \ < next)))) { value = b[1]; next = ix[1]; }\n    if (j <= m && !used[j]) {\n\
    \        if (!allowed || allowed[j-1]) {\n            int64_t reduced = ((int64_t)cost[j-1]\
    \ + INT64_C(2147483648)) - ui - v[j];\n            if (reduced < slack[j]) { slack[j]\
    \ = reduced; way[j] = j0; }\n        }\n        if (slack[j] < value || (preferFree\
    \ && next && slack[j] == value && p[next] && !p[j])) { value = slack[j]; next\
    \ = j; }\n    }\n    *delta = value;\n    return next;\n}\n#else\n#define cplib_fast_sse\
    \ cplib_fast_scalar\n#endif\n\n/* \u6839\u884C\u5C02\u7528: \u521D\u671F\u5316\
    \u30FB\u6700\u521D\u306E\u7DE9\u548C\u30FBargmin\u3092\u4E00\u56DE\u306E\u5217\
    \u8D70\u67FB\u306B\u878D\u5408\u3059\u308B\u3002 */\nstatic CPLIB_FAST_SCALAR\
    \ int64_t cplib_fast_init_scalar(\n    const int32_t *cost, const void *allowedData,\
    \ int64_t m,\n    int64_t ui, const int64_t *v, int64_t *used, const int64_t *p,\
    \ int preferFree,\n    int64_t *slack, int64_t *way, int64_t j0, int64_t *delta)\
    \ {\n    const unsigned char *allowed = (const unsigned char*)allowedData;\n \
    \   int64_t best = INT64_MAX, next = 0;\n    for (int64_t j = 1; j <= m; ++j)\
    \ {\n        used[j] = 0; way[j] = 0;\n        slack[j] = (!allowed || allowed[j-1])\
    \ ? ((int64_t)cost[j-1] + INT64_C(2147483648)) - ui - v[j] : INT64_MAX;\n    \
    \    if (slack[j] < best || (preferFree && next && slack[j] == best && p[next]\
    \ && !p[j])) { best = slack[j]; next = j; }\n    }\n    *delta = best;\n    return\
    \ next;\n}\n#if defined(CPLIB_FAST_SSE)\n/* 64\u30D3\u30C3\u30C82\u5217\u305A\u3064\
    \u7DE9\u548C\u30FBway\u66F4\u65B0\u30FBargmin\u3092\u5B9F\u884C\u3059\u308B\u3002\
    \u672B\u5C3E\u306F\u30B9\u30AB\u30E9\u30FC\u51E6\u7406\u3002 */\n__attribute__((target(\"\
    sse4.2\"),noinline))\nstatic int64_t cplib_fast_init_sse(\n    const int32_t *cost,\
    \ const void *allowedData, int64_t m,\n    int64_t ui, const int64_t *v, int64_t\
    \ *used, const int64_t *p, int preferFree,\n    int64_t *slack, int64_t *way,\
    \ int64_t j0, int64_t *delta) {\n    const unsigned char *allowed = (const unsigned\
    \ char*)allowedData;\n    const __m128i inf = _mm_set1_epi64x(INT64_MAX), zero\
    \ = _mm_setzero_si128();\n    const __m128i offset = _mm_set1_epi64x(INT64_C(2147483648)\
    \ - ui);\n    const __m128i prev = _mm_set1_epi64x(j0);\n    __m128i best = inf,\
    \ indices = zero, bestFree = zero;\n    int64_t j = 1;\n    for (; j + 1 <= m;\
    \ j += 2) {\n        __m128i active = _mm_set1_epi64x(-1LL);\n        __m128i\
    \ edge = allowed ? _mm_set_epi64x(allowed[j] ? -1LL : 0LL, allowed[j-1] ? -1LL\
    \ : 0LL) : _mm_set1_epi64x(-1LL);\n        __m128i c = _mm_cvtepi32_epi64(_mm_loadl_epi64((const\
    \ __m128i*)(cost+j-1)));\n        __m128i reduced = _mm_sub_epi64(_mm_add_epi64(c,\
    \ offset), _mm_loadu_si128((const __m128i*)(v+j)));\n        __m128i value = _mm_blendv_epi8(inf,\
    \ reduced, edge);\n        _mm_storeu_si128((__m128i*)(slack+j), value);\n   \
    \     _mm_storeu_si128((__m128i*)(way+j), zero);\n        _mm_storeu_si128((__m128i*)(used+j),\
    \ zero);\n        __m128i freeCol = _mm_cmpeq_epi64(_mm_loadu_si128((const __m128i*)(p+j)),\
    \ zero);\n        __m128i better = _mm_cmpgt_epi64(best, value);\n        if (preferFree)\
    \ better = _mm_or_si128(better, _mm_and_si128(_mm_cmpeq_epi64(best, value), _mm_andnot_si128(bestFree,\
    \ freeCol)));\n        better = _mm_and_si128(active, _mm_andnot_si128(_mm_cmpeq_epi64(value,\
    \ inf), better));\n        bestFree = _mm_blendv_epi8(bestFree, freeCol, better);\n\
    \        best = _mm_blendv_epi8(best, value, better);\n        indices = _mm_blendv_epi8(indices,\
    \ _mm_set_epi64x(j+1, j), better);\n    }\n    int64_t b[2], ix[2];\n    _mm_storeu_si128((__m128i*)b,\
    \ best); _mm_storeu_si128((__m128i*)ix, indices);\n    int64_t next = ix[0], value\
    \ = b[0];\n    if (b[1] < value || (b[1] == value && ix[1] && (!next || (preferFree\
    \ && p[next] && !p[ix[1]]) || ((!preferFree || (!p[next] == !p[ix[1]])) && ix[1]\
    \ < next)))) { value = b[1]; next = ix[1]; }\n    if (j <= m) {\n        used[j]\
    \ = 0; way[j] = 0;\n        slack[j] = (!allowed || allowed[j-1]) ? ((int64_t)cost[j-1]\
    \ + INT64_C(2147483648)) - ui - v[j] : INT64_MAX;\n        if (slack[j] < value\
    \ || (preferFree && next && slack[j] == value && p[next] && !p[j])) { value =\
    \ slack[j]; next = j; }\n    }\n    *delta = value;\n    return next;\n}\n#else\n\
    #define cplib_fast_init_sse cplib_fast_init_scalar\n#endif\n\n/* \u5165\u529B\u5024\
    \u306E\u6700\u5C0F\u5024\u3060\u3051\u309232\u30D3\u30C3\u30C8\u3067\u6BD4\u8F03\
    \u3059\u308B\u3002\u5DEE\u30FB\u53CC\u5BFE\u30FB\u8DDD\u96E2\u306E\u6F14\u7B97\
    \u306F64\u30D3\u30C3\u30C8\u306E\u307E\u307E\u3002 */\nstatic int32_t cplib_fast_row_min_scalar(const\
    \ int32_t *row, int64_t m) {\n    int32_t best = row[0];\n    for (int64_t j =\
    \ 1; j < m; ++j) if (row[j] < best) best = row[j];\n    return best;\n}\n#if defined(CPLIB_FAST_SSE)\n\
    __attribute__((target(\"sse4.2\"),noinline))\nstatic int32_t cplib_fast_row_min_sse(const\
    \ int32_t *row, int64_t m) {\n    __m128i best = _mm_set1_epi32(INT32_MAX);\n\
    \    int64_t j = 0;\n    for (; j+3 < m; j += 4) best = _mm_min_epi32(best, _mm_loadu_si128((const\
    \ __m128i*)(row+j)));\n    best = _mm_min_epi32(best, _mm_shuffle_epi32(best,\
    \ _MM_SHUFFLE(1,0,3,2)));\n    best = _mm_min_epi32(best, _mm_shuffle_epi32(best,\
    \ _MM_SHUFFLE(2,3,0,1)));\n    int32_t value = _mm_cvtsi128_si32(best);\n    for\
    \ (; j < m; ++j) if (row[j] < value) value = row[j];\n    return value;\n}\n#else\n\
    #define cplib_fast_row_min_sse cplib_fast_row_min_scalar\n#endif\n\n/* 4\u5217\
    \u306E64\u30D3\u30C3\u30C8\u7DE9\u548C\u3002AVX-512\u3068\u306F\u5225\u306Etarget\u95A2\
    \u6570\u306B\u9589\u3058\u8FBC\u3081\u308B\u3002 */\n#if defined(CPLIB_FAST_SSE)\
    \ && !defined(CPLIB_FAST_NO_AVX2)\n__attribute__((target(\"avx2\"),noinline))\n\
    static int64_t cplib_fast_avx2(const int32_t *cost, const void *allowedData, int64_t\
    \ m,\n    int64_t ui, const int64_t *v, int64_t *used, const int64_t *p, int preferFree,\n\
    \    int64_t *slack, int64_t *way, int64_t j0, int64_t *delta, int initialize)\
    \ {\n    const unsigned char *allowed = (const unsigned char*)allowedData;\n \
    \   const __m256i inf = _mm256_set1_epi64x(INT64_MAX), zero = _mm256_setzero_si256();\n\
    \    const __m256i offset = _mm256_set1_epi64x(INT64_C(2147483648)-ui);\n    const\
    \ __m256i previous = _mm256_set1_epi64x(j0);\n    __m256i best = inf, indices\
    \ = zero, bestFree = zero;\n    __m256i columns = _mm256_setr_epi64x(1,2,3,4);\n\
    \    int64_t j = 1;\n    for (; j <= m-3; j += 4) {\n        __m256i active =\
    \ initialize ? _mm256_set1_epi64x(-1) : _mm256_cmpeq_epi64(_mm256_loadu_si256((const\
    \ __m256i*)(used+j)),zero);\n        __m256i edge = allowed ? _mm256_setr_epi64x(allowed[j-1]\
    \ ? -1LL : 0LL,allowed[j] ? -1LL : 0LL,\n            allowed[j+1] ? -1LL : 0LL,allowed[j+2]\
    \ ? -1LL : 0LL) : _mm256_set1_epi64x(-1);\n        __m256i c = _mm256_cvtepi32_epi64(_mm_loadu_si128((const\
    \ __m128i*)(cost+j-1)));\n        __m256i reduced = _mm256_sub_epi64(_mm256_add_epi64(c,offset),_mm256_loadu_si256((const\
    \ __m256i*)(v+j)));\n        __m256i value;\n        if (initialize) {\n     \
    \       value = _mm256_blendv_epi8(inf,reduced,edge);\n            _mm256_storeu_si256((__m256i*)(slack+j),value);\n\
    \            _mm256_storeu_si256((__m256i*)(way+j),zero);\n            _mm256_storeu_si256((__m256i*)(used+j),zero);\n\
    \        } else {\n            __m256i old = _mm256_loadu_si256((const __m256i*)(slack+j));\n\
    \            __m256i improve = _mm256_and_si256(_mm256_and_si256(active,edge),_mm256_cmpgt_epi64(old,reduced));\n\
    \            value = _mm256_blendv_epi8(old,reduced,improve);\n            _mm256_storeu_si256((__m256i*)(slack+j),value);\n\
    \            __m256i oldway = _mm256_loadu_si256((const __m256i*)(way+j));\n \
    \           _mm256_storeu_si256((__m256i*)(way+j),_mm256_blendv_epi8(oldway,previous,improve));\n\
    \        }\n        __m256i freeCol = _mm256_cmpeq_epi64(_mm256_loadu_si256((const\
    \ __m256i*)(p+j)),zero);\n        __m256i better = _mm256_cmpgt_epi64(best,value);\n\
    \        if (preferFree) better = _mm256_or_si256(better,_mm256_and_si256(_mm256_cmpeq_epi64(value,best),_mm256_andnot_si256(bestFree,freeCol)));\n\
    \        better = _mm256_and_si256(active,_mm256_andnot_si256(_mm256_cmpeq_epi64(value,inf),better));\n\
    \        bestFree = _mm256_blendv_epi8(bestFree,freeCol,better);\n        best\
    \ = _mm256_blendv_epi8(best,value,better);\n        indices = _mm256_blendv_epi8(indices,columns,better);\n\
    \        columns = _mm256_add_epi64(columns,_mm256_set1_epi64x(4));\n    }\n \
    \   int64_t values[4], ids[4], next = 0, value = INT64_MAX;\n    _mm256_storeu_si256((__m256i*)values,best);\
    \ _mm256_storeu_si256((__m256i*)ids,indices);\n    for (int lane = 0; lane < 4;\
    \ ++lane) {\n        int64_t col = ids[lane];\n        if (col && (!next || values[lane]\
    \ < value || (values[lane] == value &&\n            ((preferFree && p[next] &&\
    \ !p[col]) || ((!preferFree || (!p[next] == !p[col])) && col < next))))) {\n \
    \           next = col; value = values[lane];\n        }\n    }\n    for (; j\
    \ <= m; ++j) {\n        if (initialize) {\n            used[j] = 0; way[j] = 0;\n\
    \            slack[j] = (!allowed || allowed[j-1]) ? ((int64_t)cost[j-1]+INT64_C(2147483648))-ui-v[j]\
    \ : INT64_MAX;\n        } else {\n            if (used[j]) continue;\n       \
    \     if (!allowed || allowed[j-1]) {\n                int64_t reduced = ((int64_t)cost[j-1]+INT64_C(2147483648))-ui-v[j];\n\
    \                if (reduced < slack[j]) { slack[j] = reduced; way[j] = j0; }\n\
    \            }\n        }\n        if (slack[j] < value || (preferFree && next\
    \ && slack[j] == value && p[next] && !p[j])) { value=slack[j]; next=j; }\n   \
    \ }\n    *delta = value;\n    return next;\n}\n/* \u884C\u6700\u5C0F\u5024\u306F\
    \u5165\u529B\u5024\u306E\u6BD4\u8F03\u3060\u3051\u306A\u306E\u30678\u5217\u306E\
    int32\u3092\u7528\u3044\u308B\u3002 */\n__attribute__((target(\"avx2\"),noinline))\n\
    static int32_t cplib_fast_row_min_avx2(const int32_t *row, int64_t m) {\n    __m256i\
    \ best = _mm256_set1_epi32(INT32_MAX);\n    int64_t j = 0;\n    for (; j <= m-8;\
    \ j+=8) best = _mm256_min_epi32(best,_mm256_loadu_si256((const __m256i*)(row+j)));\n\
    \    int32_t values[8], value = INT32_MAX;\n    _mm256_storeu_si256((__m256i*)values,best);\n\
    \    for (int lane = 0; lane < 8; ++lane) if (values[lane] < value) value=values[lane];\n\
    \    for (; j < m; ++j) if (row[j] < value) value=row[j];\n    return value;\n\
    }\n#else\nstatic int64_t cplib_fast_avx2(const int32_t *cost, const void *allowed,\
    \ int64_t m,\n    int64_t ui, const int64_t *v, int64_t *used, const int64_t *p,\
    \ int preferFree,\n    int64_t *slack, int64_t *way, int64_t j0, int64_t *delta,\
    \ int initialize) {\n    return initialize ? cplib_fast_init_sse(cost,allowed,m,ui,v,used,p,preferFree,slack,way,j0,delta)\n\
    \        : cplib_fast_sse(cost,allowed,m,ui,v,used,p,preferFree,slack,way,j0,delta);\n\
    }\n#define cplib_fast_row_min_avx2 cplib_fast_row_min_sse\n#endif\n\n/* 8\u5217\
    \u306E64\u30D3\u30C3\u30C8\u7DE9\u548C\u3002\u521D\u56DE\u306F\u8DDD\u96E2\u30FB\
    used\u30FBway\u521D\u671F\u5316\u3082\u878D\u5408\u3059\u308B\u3002 */\n#if defined(CPLIB_FAST_SSE)\
    \ && !defined(CPLIB_FAST_NO_AVX512) && !defined(CPLIB_FAST_NO_AVX2)\n__attribute__((target(\"\
    avx512f\"),noinline))\nstatic int64_t cplib_fast_avx512(const int32_t *cost, const\
    \ void *allowedData, int64_t m,\n    int64_t ui, const int64_t *v, int64_t *used,\
    \ const int64_t *p, int preferFree,\n    int64_t *slack, int64_t *way, int64_t\
    \ j0, int64_t *delta, int initialize) {\n    const unsigned char *allowed = (const\
    \ unsigned char*)allowedData;\n    const __m512i inf = _mm512_set1_epi64(INT64_MAX),\
    \ zero = _mm512_setzero_si512();\n    const __m512i offset = _mm512_set1_epi64(INT64_C(2147483648)-ui);\n\
    \    const __m512i previous = _mm512_set1_epi64(j0);\n    __m512i best = inf,\
    \ indices = zero;\n    __m512i columns = _mm512_setr_epi64(1,2,3,4,5,6,7,8);\n\
    \    __mmask8 bestFree = 0;\n    int64_t j = 1;\n    for (; j <= m-7; j += 8)\
    \ {\n        __mmask8 active = initialize ? 0xff : _mm512_cmpeq_epi64_mask(_mm512_loadu_si512(used+j),zero);\n\
    \        __mmask8 edge = 0xff;\n        if (allowed) edge = (__mmask8)~_mm_movemask_epi8(_mm_cmpeq_epi8(_mm_loadl_epi64((const\
    \ __m128i*)(allowed+j-1)),_mm_setzero_si128()));\n        __m512i c = _mm512_cvtepi32_epi64(_mm256_loadu_si256((const\
    \ __m256i*)(cost+j-1)));\n        __m512i reduced = _mm512_sub_epi64(_mm512_add_epi64(c,offset),_mm512_loadu_si512(v+j));\n\
    \        __m512i value;\n        if (initialize) {\n            value = _mm512_mask_mov_epi64(inf,edge,reduced);\n\
    \            _mm512_storeu_si512(slack+j,value);\n            _mm512_storeu_si512(way+j,zero);\n\
    \            _mm512_storeu_si512(used+j,zero);\n        } else {\n           \
    \ __m512i old = _mm512_loadu_si512(slack+j);\n            __mmask8 improve = active\
    \ & edge & _mm512_cmplt_epi64_mask(reduced,old);\n            value = _mm512_mask_mov_epi64(old,improve,reduced);\n\
    \            _mm512_mask_storeu_epi64(slack+j,improve,reduced);\n            _mm512_mask_storeu_epi64(way+j,improve,previous);\n\
    \        }\n        __mmask8 freeCol = _mm512_cmpeq_epi64_mask(_mm512_loadu_si512(p+j),zero);\n\
    \        __mmask8 better = _mm512_cmplt_epi64_mask(value,best);\n        if (preferFree)\
    \ better |= _mm512_cmpeq_epi64_mask(value,best) & freeCol & ~bestFree;\n     \
    \   better &= active & _mm512_cmpneq_epi64_mask(value,inf);\n        bestFree\
    \ = (bestFree & ~better) | (freeCol & better);\n        best = _mm512_mask_mov_epi64(best,better,value);\n\
    \        indices = _mm512_mask_mov_epi64(indices,better,columns);\n        columns\
    \ = _mm512_add_epi64(columns,_mm512_set1_epi64(8));\n    }\n    int64_t values[8],\
    \ ids[8], next = 0, value = INT64_MAX;\n    _mm512_storeu_si512(values,best);\
    \ _mm512_storeu_si512(ids,indices);\n    for (int lane = 0; lane < 8; ++lane)\
    \ {\n        int64_t col = ids[lane];\n        if (col && (!next || values[lane]\
    \ < value || (values[lane] == value &&\n            ((preferFree && p[next] &&\
    \ !p[col]) || ((!preferFree || (!p[next] == !p[col])) && col < next))))) {\n \
    \           next = col; value = values[lane];\n        }\n    }\n    for (; j\
    \ <= m; ++j) {\n        if (initialize) {\n            used[j] = 0; way[j] = 0;\n\
    \            slack[j] = (!allowed || allowed[j-1]) ? ((int64_t)cost[j-1]+INT64_C(2147483648))-ui-v[j]\
    \ : INT64_MAX;\n        } else {\n            if (used[j]) continue;\n       \
    \     if (!allowed || allowed[j-1]) {\n                int64_t reduced = ((int64_t)cost[j-1]+INT64_C(2147483648))-ui-v[j];\n\
    \                if (reduced < slack[j]) { slack[j] = reduced; way[j] = j0; }\n\
    \            }\n        }\n        if (slack[j] < value || (preferFree && next\
    \ && slack[j] == value && p[next] && !p[j])) { value=slack[j]; next=j; }\n   \
    \ }\n    *delta = value;\n    return next;\n}\n/* \u6700\u5C0F\u5024\u306E\u6BD4\
    \u8F03\u3060\u305116\u5217\u305A\u3064\u884C\u3044\u3001\u30DD\u30C6\u30F3\u30B7\
    \u30E3\u30EB\u7B49\u306E\u7B97\u8853\u306F64\u30D3\u30C3\u30C8\u3092\u4FDD\u3064\
    \u3002 */\n__attribute__((target(\"avx512f\"),noinline))\nstatic int32_t cplib_fast_row_min_avx512(const\
    \ int32_t *row, int64_t m) {\n    __m512i best = _mm512_set1_epi32(INT32_MAX);\n\
    \    int64_t j = 0;\n    for (; j <= m-16; j+=16) best = _mm512_min_epi32(best,_mm512_loadu_si512(row+j));\n\
    \    int32_t value = _mm512_reduce_min_epi32(best);\n    for (; j < m; ++j) if\
    \ (row[j] < value) value=row[j];\n    return value;\n}\n#else\nstatic int64_t\
    \ cplib_fast_avx512(const int32_t *cost, const void *allowed, int64_t m,\n   \
    \ int64_t ui, const int64_t *v, int64_t *used, const int64_t *p, int preferFree,\n\
    \    int64_t *slack, int64_t *way, int64_t j0, int64_t *delta, int initialize)\
    \ {\n    return initialize ? cplib_fast_init_sse(cost,allowed,m,ui,v,used,p,preferFree,slack,way,j0,delta)\n\
    \        : cplib_fast_sse(cost,allowed,m,ui,v,used,p,preferFree,slack,way,j0,delta);\n\
    }\n#define cplib_fast_row_min_avx512 cplib_fast_row_min_sse\n#endif\n\n/* \u8DDD\
    \u96E2\u3092\u7D76\u5BFE\u5024\u3067\u4FDD\u6301\u3057\u3001\u5897\u52A0\u304C\
    \u78BA\u5B9A\u3057\u305F\u6642\u3060\u3051\u8A2A\u554F\u5217\u306E\u53CC\u5BFE\
    \u5909\u6570\u3092\u66F4\u65B0\u3059\u308B\u3002 */\nstatic int cplib_fast_solve(const\
    \ void *costData, const void *allowedData,\n    int64_t n, int64_t m, int simd,\
    \ int preferFree, int fused, int greedy,\n    int64_t *u, int64_t *v, int64_t\
    \ *p, int64_t *way,\n    int64_t *dist, int64_t *used, int64_t *visited, int64_t\
    \ *matched, int64_t *stats) {\n    const int32_t *const *cost = (const int32_t\
    \ *const*)costData;\n    const void *const *allowed = (const void *const*)allowedData;\n\
    \    if (greedy && !allowed) {\n        for (int64_t i = 1; i <= n; ++i) {\n \
    \           int32_t minimum = simd == 3 ? cplib_fast_row_min_avx2(cost[i-1],m)\
    \ : simd == 2 ? cplib_fast_row_min_avx512(cost[i-1],m) : simd ? cplib_fast_row_min_sse(cost[i-1],m)\
    \ : cplib_fast_row_min_scalar(cost[i-1],m);\n            u[i] = (int64_t)minimum\
    \ + INT64_C(2147483648);\n#ifdef CPLIB_FAST_STATS\n            stats[3] += m;\n\
    #endif\n            for (int64_t j = 1; j <= m; ++j) {\n#ifdef CPLIB_FAST_STATS\n\
    \                ++stats[4];\n#endif\n                if (!p[j] && cost[i-1][j-1]\
    \ == minimum) { p[j] = i; matched[i] = 1; break; }\n            }\n        }\n\
    \    }\n    for (int64_t i = 1; i <= n; ++i) {\n        if (matched[i]) continue;\n\
    \        p[0] = i;\n        if (!fused) for (int64_t j = 0; j <= m; ++j) { dist[j]\
    \ = INT64_MAX; used[j] = 0; }\n        int64_t j0 = 0, distance = 0, count = 0;\n\
    \        for (;;) {\n            used[j0] = 1;\n            int64_t row = p[j0];\n\
    \            int64_t next;\n            if (fused && !j0) {\n                next\
    \ = simd == 3 ? cplib_fast_avx2(cost[row-1], allowed ? allowed[row-1] : 0, m,\n\
    \                    u[row], v, used, p, preferFree, dist, way, 0, &distance,\
    \ 1) : simd == 2 ? cplib_fast_avx512(cost[row-1], allowed ? allowed[row-1] : 0,\
    \ m,\n                    u[row], v, used, p, preferFree, dist, way, 0, &distance,\
    \ 1) : simd ? cplib_fast_init_sse(cost[row-1], allowed ? allowed[row-1] : 0, m,\n\
    \                    u[row], v, used, p, preferFree, dist, way, 0, &distance)\n\
    \                    : cplib_fast_init_scalar(cost[row-1], allowed ? allowed[row-1]\
    \ : 0, m,\n                    u[row], v, used, p, preferFree, dist, way, 0, &distance);\n\
    \            } else next = simd == 3 ? cplib_fast_avx2(cost[row-1], allowed ?\
    \ allowed[row-1] : 0, m,\n                u[row]-distance, v, used, p, preferFree,\
    \ dist, way, j0, &distance, 0) : simd == 2 ? cplib_fast_avx512(cost[row-1], allowed\
    \ ? allowed[row-1] : 0, m,\n                u[row]-distance, v, used, p, preferFree,\
    \ dist, way, j0, &distance, 0) : simd ? cplib_fast_sse(cost[row-1], allowed ?\
    \ allowed[row-1] : 0, m,\n                u[row] - distance, v, used, p, preferFree,\
    \ dist, way, j0, &distance)\n                : cplib_fast_scalar(cost[row-1],\
    \ allowed ? allowed[row-1] : 0, m,\n                u[row] - distance, v, used,\
    \ p, preferFree, dist, way, j0, &distance);\n#ifdef CPLIB_FAST_STATS\n       \
    \     ++stats[0]; stats[1] += m;\n#endif\n            if (!next) return 0;\n \
    \           j0 = next;\n            if (!p[j0]) break;\n            visited[count++]\
    \ = j0;\n        }\n        u[i] += distance;\n        for (int64_t k = 0; k <\
    \ count; ++k) {\n            int64_t col = visited[k], delta = distance - dist[col];\n\
    \            u[p[col]] += delta; v[col] -= delta;\n        }\n#ifdef CPLIB_FAST_STATS\n\
    \        stats[2] += count + 1;\n#endif\n        while (j0) { int64_t prev = way[j0];\
    \ p[j0] = p[prev]; j0 = prev; }\n    }\n    return 1;\n}\n\"\"\".}\n    proc solveFast(cost,\
    \ allowed: pointer, n, m: int, simd, preferFree, fused, greedy: cint,\n      \
    \             u, v, p, way, dist, used, visited, matched, stats: ptr int): cint\n\
    \                   {.importc: \"cplib_fast_solve\", nodecl.}\n\n    proc probeSse():\
    \ cint {.importc: \"cplib_fast_has_sse\", nodecl.}\n    proc assignment_int32_simd_available*():\
    \ bool =\n        ## \u6BD4\u8F03\u7528SSE4.2\u7D4C\u8DEF\u306E\u5229\u7528\u53EF\
    \u5426\u3092\u8FD4\u3059\u3002\n        probeSse() != 0\n\n    proc probeAvx2():\
    \ cint {.importc: \"cplib_fast_has_avx2\", nodecl.}\n    proc probeAvx512(): cint\
    \ {.importc: \"cplib_fast_has_avx512\", nodecl.}\n    let assignmentInt32Avx2Ready\
    \ = probeAvx2() != 0\n    let assignmentInt32Avx512Ready = probeAvx512() != 0\n\
    \n    proc assignment_int32_avx2_available*(): bool =\n        ## \u30E2\u30B8\
    \u30E5\u30FC\u30EB\u521D\u671F\u5316\u6642\u306BCPU\u3068OS\u3092\u691C\u67FB\u3057\
    \u305F\u7D50\u679C\u3092\u8FD4\u3059\u3002\n        assignmentInt32Avx2Ready\n\
    \n    proc assignment_int32_avx512_available*(): bool =\n        ## \u30E2\u30B8\
    \u30E5\u30FC\u30EB\u521D\u671F\u5316\u6642\u306BCPU\u3068OS\u3092\u691C\u67FB\u3057\
    \u305F\u7D50\u679C\u3092\u8FD4\u3059\u3002\n        assignmentInt32Avx512Ready\n\
    \n    proc assignment_int32_vector_backend*(requested: AssignmentInt32Vector):\
    \ AssignmentInt32Vector =\n        ## \u81EA\u52D5\u9078\u629E\u306FAVX-512\u3001\
    AVX2\u306E\u9806\u3002\u660E\u793A\u8981\u6C42\u304C\u975E\u5BFE\u5FDC\u306A\u3089\
    ValueError\u3002\n        case requested\n        of assignmentVectorSse:\n  \
    \          return assignmentVectorSse\n        of assignmentVectorAvx512:\n  \
    \          if assignment_int32_avx512_available(): return assignmentVectorAvx512\n\
    \            raise newException(ValueError, \"AVX-512 requested but CPU/OS support\
    \ is unavailable\")\n        of assignmentVectorAvx2:\n            if assignment_int32_avx2_available():\
    \ return assignmentVectorAvx2\n            raise newException(ValueError, \"AVX2\
    \ requested but CPU/OS support is unavailable\")\n        of assignmentVectorAuto:\n\
    \            if assignment_int32_avx512_available(): return assignmentVectorAvx512\n\
    \            if assignment_int32_avx2_available(): return assignmentVectorAvx2\n\
    \            raise newException(ValueError, \"automatic int32 assignment requires\
    \ AVX2 CPU/OS support\")\n\n    proc min_cost_assignment_int32_fast*(cost: openArray[seq[int32]],\n\
    \            allowed: openArray[seq[bool]] = [],\n            backend: AssignmentInt32Backend\
    \ = assignmentSimd,\n            tieBreak: AssignmentInt32TieBreak = assignmentPreferFree,\n\
    \            fuseInitialization: bool = true, greedyDense: bool = true,\n    \
    \        vector: AssignmentInt32Vector = assignmentVectorAuto): MinCostAssignmentResult\
    \ =\n        ## int32\u8CBB\u7528\u306E\u6700\u5C0F\u5272\u5F53\u3002\u9045\u5EF6\
    \u53CC\u5BFE\u66F4\u65B0\u3067\u6642\u9593O(N\xB2M)\u3001\u8FFD\u52A0\u9818\u57DF\
    O(N+M)\u3002\n        ## \u65E2\u5B9A\u306FAVX-512\u3001AVX2\u306E\u9806\u306B\
    \u81EA\u52D5\u9078\u629E\u3002\u4E21\u65B9\u975E\u5BFE\u5FDC\u306A\u3089ValueError\u3002\
    \n        ## N<=32767\u3002\u5185\u90E8\u306E\u7B26\u53F7\u4ED8\u304D\u6574\u6570\
    \u306F64bit\u306Eint\u3002\u7981\u5247\u8FBA\u30FB\u4E0D\u80FD\u30FB\u5F62\u72B6\
    \u691C\u67FB\u306F\u65E2\u5B58int32\u7248\u3068\u540C\u3058\u3002\n        ##\
    \ \u540C\u8DDD\u96E2\u3067\u306F\u672A\u5272\u5F53\u5217\u3092\u512A\u5148\u3059\
    \u308B\u305F\u3081\u3001\u540C\u3058\u6700\u9069\u8CBB\u7528\u3067\u3082\u5272\
    \u5F53\u5217\u306F\u65E2\u5B58\u7248\u3068\u7570\u306A\u308A\u3046\u308B\u3002\
    \n        ## \u5BC6\u884C\u5217\u3067\u306F\u884C\u6700\u5C0F\u5024\u3067\u53CC\
    \u5BFE\u3068\u8CAA\u6B32\u30DE\u30C3\u30C1\u30F3\u30B0\u3092\u521D\u671F\u5316\
    \u3059\u308B\u3002\n        ## assignmentStable\u306F\u8CAA\u6B32\u521D\u671F\u5316\
    \u3092\u7121\u52B9\u5316\u3057\u3001\u6700\u5C0F\u5217\u756A\u53F7\u306E\u540C\
    \u5024\u898F\u5247\u3092\u7DAD\u6301\u3059\u308B\u3002\n        let selected =\
    \ if backend == assignmentScalar: assignmentVectorSse\n                      \
    \ else: assignment_int32_vector_backend(vector)\n        let n = cost.len\n  \
    \      let m = if n == 0: 0 else: cost[0].len\n        if n > 32767 or n == high(int)\
    \ or m == high(int):\n            raise newException(ValueError, \"int32 assignment\
    \ requires N <= 32767 and N,M < high(int)\")\n        for row in cost:\n     \
    \       if row.len != m:\n                raise newException(ValueError, \"cost\
    \ matrix must be rectangular\")\n        if allowed.len != 0:\n            if\
    \ allowed.len != n:\n                raise newException(ValueError, \"allowed\
    \ matrix must have the same shape\")\n            for row in allowed:\n      \
    \          if row.len != m:\n                    raise newException(ValueError,\
    \ \"allowed matrix must have the same shape\")\n        if n == 0:\n         \
    \   result.feasible = true\n            return\n        if n > m: return\n   \
    \     var rows = newSeq[ptr int32](n)\n        var masks = newSeq[pointer](if\
    \ allowed.len == 0: 0 else: n)\n        for i in 0..<n:\n            rows[i] =\
    \ unsafeAddr cost[i][0]\n            if masks.len != 0: masks[i] = cast[pointer](unsafeAddr\
    \ allowed[i][0])\n        var u = newSeq[int](n+1)\n        var v = newSeq[int](m+1)\n\
    \        var p = newSeq[int](m+1)\n        var way = newSeq[int](m+1)\n      \
    \  var dist = newSeq[int](m+1)\n        var used = newSeq[int](m+1)\n        var\
    \ visited = newSeq[int](n)\n        var matched = newSeq[int](n+1)\n        var\
    \ stats: array[5, int]\n        let simd = if backend == assignmentScalar: 0\n\
    \                   elif selected == assignmentVectorAvx512: 2\n             \
    \      elif selected == assignmentVectorAvx2: 3\n                   elif assignment_int32_simd_available():\
    \ 1\n                   else: 0\n        let feasible = solveFast(addr rows[0],\
    \ (if masks.len == 0: nil else: addr masks[0]),\n            n, m, cint(simd),\
    \ cint(tieBreak == assignmentPreferFree), cint(fuseInitialization), cint(greedyDense\
    \ and tieBreak == assignmentPreferFree),\n            addr u[0], addr v[0], addr\
    \ p[0], addr way[0], addr dist[0], addr used[0],\n            addr visited[0],\
    \ addr matched[0], addr stats[0])\n        when defined(hungarianFastStats):\n\
    \            stderr.writeLine(\"expansions=\", stats[0], \" columns=\", stats[1],\
    \ \" potentialUpdates=\", stats[2], \" greedyMinColumns=\", stats[3], \" greedyTieColumns=\"\
    , stats[4])\n        if feasible == 0: return\n        result.columnOfRow = newSeq[int](n)\n\
    \        for j in 1..m:\n            if p[j] != 0:\n                result.columnOfRow[p[j]-1]\
    \ = j-1\n                result.cost += int(cost[p[j]-1][j-1])\n        result.feasible\
    \ = true\n\n    proc min_cost_assignment_int32_avx512*(cost: openArray[seq[int32]],\n\
    \            allowed: openArray[seq[bool]] = []): MinCostAssignmentResult =\n\
    \        ## AVX-512\u3092\u660E\u793A\u8981\u6C42\u3059\u308B\u3002\u975E\u5BFE\
    \u5FDCCPU/OS\u3067\u306FValueError\u3002\n        min_cost_assignment_int32_fast(cost,\
    \ allowed, vector = assignmentVectorAvx512)\n\n    proc min_cost_assignment_int32_avx2*(cost:\
    \ openArray[seq[int32]],\n            allowed: openArray[seq[bool]] = []): MinCostAssignmentResult\
    \ =\n        ## AVX2\u3092\u660E\u793A\u8981\u6C42\u3059\u308B\u3002\u975E\u5BFE\
    \u5FDCCPU/OS\u3067\u306FValueError\u3002\n        min_cost_assignment_int32_fast(cost,\
    \ allowed, vector = assignmentVectorAvx2)\n\n    proc min_cost_assignment*[T:\
    \ SomeSignedInt](cost: openArray[seq[T]],\n            allowed: openArray[seq[bool]]\
    \ = []): MinCostAssignmentResult =\n        ## int32\u306FAVX-512/AVX2\u3092\u81EA\
    \u52D5\u9078\u629E\u3057\u3001\u4ED6\u306E\u7B26\u53F7\u4ED8\u304D\u6574\u6570\
    \u578B\u306F\u6C4E\u7528128bit\u7248\u3092\u4F7F\u3046\u3002\n        ## int32\u7D4C\
    \u8DEF\u306FN<=32767\u3001AVX2\u5BFE\u5FDCCPU/OS\u304C\u5FC5\u8981\u3002\u540C\
    \u5024\u89E3\u306E\u5217\u9806\u306F\u6C4E\u7528\u7248\u3068\u7570\u306A\u308A\
    \u3046\u308B\u3002\n        ## \u578B\u3092\u72ED\u3081\u308B\u6697\u9ED9\u5909\
    \u63DB\u306F\u884C\u308F\u306A\u3044\u3002\u6642\u9593O(N\xB2M)\u3001\u8FFD\u52A0\
    \u9818\u57DFO(N+M)\u3002\n        when T is int32:\n            min_cost_assignment_int32_fast(cost,\
    \ allowed)\n        else:\n            min_cost_assignment_wide(cost, allowed)\n"
  dependsOn: []
  isVerificationFile: false
  path: cplib/graph/hungarian.nim
  requiredBy: []
  timestamp: '2026-10-11 12:58:31+09:00'
  verificationStatus: LIBRARY_ALL_AC
  verifiedWith:
  - verify/graph/hungarian_assignment_test.nim
  - verify/graph/hungarian_assignment_test.nim
  - verify/AI/hungarian_simd_test.nim
  - verify/AI/hungarian_simd_test.nim
  - verify/AI/hungarian_test.nim
  - verify/AI/hungarian_test.nim
  - verify/AI/hungarian_simd_boundaries_test.nim
  - verify/AI/hungarian_simd_boundaries_test.nim
documentation_of: cplib/graph/hungarian.nim
layout: document
redirect_from:
- /library/cplib/graph/hungarian.nim
- /library/cplib/graph/hungarian.nim.html
title: cplib/graph/hungarian.nim
---

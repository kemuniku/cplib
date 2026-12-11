when not declared CPLIB_HEURISTIC_ANNEALER:
    const CPLIB_HEURISTIC_ANNEALER* = 1
    import math, random

    type Annealer* = object
        tStart, tEnd, logStart, logEnd, current: float

    proc initAnnealer*(tStart, tEnd: float): Annealer =
        ## 正の有限な初期温度と最終温度を指定し、初期温度から焼きなましを始める。O(1)。
        assert 0.0 < tStart and tStart < Inf
        assert 0.0 < tEnd and tEnd < Inf
        Annealer(tStart: tStart, tEnd: tEnd, logStart: ln(tStart),
            logEnd: ln(tEnd), current: tStart)

    proc update*(sa: var Annealer, progress: float) =
        ## 進捗を [0, 1] に収め、幾何補間で現在の温度を更新する。O(1)。
        assert not progress.isNaN
        if progress <= 0.0 or sa.tStart == sa.tEnd:
            sa.current = sa.tStart
        elif progress >= 1.0:
            sa.current = sa.tEnd
        else:
            # 温度の比が浮動小数点数の範囲を外れる場合も扱えるよう、対数を補間する。
            let t = exp((1.0 - progress) * sa.logStart + progress * sa.logEnd)
            sa.current = clamp(t, min(sa.tStart, sa.tEnd), max(sa.tStart, sa.tEnd))

    proc temperature*(sa: Annealer): float {.inline.} =
        ## 最後に更新した温度を返す。O(1)。
        sa.current

    proc accept*(sa: Annealer, delta: SomeNumber, rng: var Rand): bool {.inline.} =
        ## 最大化の差分（新スコア - 旧スコア）から採否を判定する。O(1)。
        ## 非負なら乱数を使わず採用し、負なら現在の温度 T で確率 exp(delta / T) で採用する。
        ## 差分が NaN の場合は乱数を使わず棄却する。
        if delta < 0:
            return rng.rand(1.0) < exp(float(delta) / sa.current)
        delta >= 0

    proc accept*(sa: var Annealer, delta: SomeNumber, progress: float, rng: var Rand): bool {.inline.} =
        ## 進捗で温度を更新してから採否を判定する。温度を使い回す場合は update と accept を分ける。O(1)。
        sa.update(progress)
        sa.accept(delta, rng)

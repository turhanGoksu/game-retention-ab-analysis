-- Percentiles of rounds played per A/B group. The data is right-skewed, so the
-- median says more about a typical player than the mean.
-- pandas: df_clean.groupby("version")["sum_gamerounds"].quantile([0.25, 0.5, 0.75, 0.9])

SELECT
  version,
  COUNT(*) AS n_players,
  AVG(sum_gamerounds) AS mean_rounds,
  -- APPROX_QUANTILES(x, 100) splits the values into 100 equal parts and returns
  -- the 101 boundaries as an array; OFFSET(50) picks the 50th one, the median.
  -- It is approximate: fast on huge tables, close to the exact value.
  APPROX_QUANTILES(sum_gamerounds, 100)[OFFSET(25)] AS p25_rounds,
  APPROX_QUANTILES(sum_gamerounds, 100)[OFFSET(50)] AS median_rounds,
  APPROX_QUANTILES(sum_gamerounds, 100)[OFFSET(75)] AS p75_rounds,
  APPROX_QUANTILES(sum_gamerounds, 100)[OFFSET(90)] AS p90_rounds
FROM `game-retention-ab.cookie_cats.players_clean`
GROUP BY version
ORDER BY version;

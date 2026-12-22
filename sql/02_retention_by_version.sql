-- Player count and 1-day / 7-day retention rate per A/B group.
-- pandas: df_clean.groupby("version")[["retention_1", "retention_7"]].mean()
-- Self-contained version that shows a CTE; later queries read from the
-- players_clean view (03_create_players_clean_view.sql) instead.

WITH players_clean AS (
  SELECT *
  FROM `game-retention-ab.cookie_cats.players_raw`
  WHERE sum_gamerounds < 10000  -- drop the invalid outlier
)

SELECT
  version,
  COUNT(*) AS n_players,
  -- AVG only accepts numbers in BigQuery, so map TRUE/FALSE to 1/0 first
  AVG(CASE WHEN retention_1 THEN 1 ELSE 0 END) AS retention_1_rate,
  AVG(CASE WHEN retention_7 THEN 1 ELSE 0 END) AS retention_7_rate
FROM players_clean
GROUP BY version
ORDER BY version;

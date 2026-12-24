-- Top 3 players by rounds played in each A/B group ("top N per group").
-- pandas: df_clean.sort_values("sum_gamerounds", ascending=False).groupby("version").head(3)

WITH ranked AS (
  SELECT
    version,
    userid,
    sum_gamerounds,
    -- Number the players 1, 2, 3, ... inside each group, highest rounds first
    ROW_NUMBER() OVER (
      PARTITION BY version
      ORDER BY sum_gamerounds DESC
    ) AS rank_in_group
  FROM `game-retention-ab.cookie_cats.players_clean`
)

-- A window result cannot be filtered in the same SELECT's WHERE
-- (WHERE runs before window functions), so filter it here
SELECT
  version,
  rank_in_group,
  userid,
  sum_gamerounds
FROM ranked
WHERE rank_in_group <= 3
ORDER BY version, rank_in_group;

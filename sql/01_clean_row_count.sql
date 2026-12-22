-- Row count after removing the invalid outlier (49,854 rounds in 14 days).
-- Rule and reasoning: notebooks/01_first_look.ipynb
-- pandas: (df["sum_gamerounds"] < 10_000).sum()
-- Expected: 90,188

SELECT COUNT(*) AS n_players
FROM `game-retention-ab.cookie_cats.players_raw`
WHERE sum_gamerounds < 10000;

-- Cleaned player table, kept in one place for every later query and the
-- Looker Studio dashboard. Rule and reasoning: notebooks/01_first_look.ipynb
-- Note: in the BigQuery sandbox, tables and views expire after 60 days.

CREATE OR REPLACE VIEW `game-retention-ab.cookie_cats.players_clean` AS
SELECT
  userid,
  version,
  sum_gamerounds,
  retention_1,
  retention_7
FROM `game-retention-ab.cookie_cats.players_raw`
WHERE sum_gamerounds < 10000;  -- drop the invalid outlier (49,854 rounds)

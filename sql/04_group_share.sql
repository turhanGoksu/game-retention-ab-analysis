-- Share of all assigned players in each A/B group (the SRM check in SQL).
-- Uses the raw table on purpose: SRM checks the assignment, before any cleaning.
-- pandas: df["version"].value_counts(normalize=True)

SELECT
  version,
  COUNT(*) AS n_players,
  -- Window function: SUM over the whole result (empty OVER) = all players.
  -- It runs after GROUP BY, so it sees one row per group.
  COUNT(*) / SUM(COUNT(*)) OVER () AS share_of_players
FROM `game-retention-ab.cookie_cats.players_raw`
GROUP BY version
ORDER BY version;

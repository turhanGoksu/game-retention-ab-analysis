-- View for the LiveOps dashboard in Looker Studio.
-- Booleans become 0/1 so that AVG gives a rate, and each player gets the risk segment
-- from the churn model: a player who did not come back on day 1 is at risk.
-- pandas equivalent: df_clean.assign(returned_day_7=df_clean["retention_7"].astype(int), ...)
CREATE OR REPLACE VIEW `game-retention-ab.cookie_cats.players_liveops` AS
SELECT
  userid,
  version,
  CASE WHEN retention_1 THEN 1 ELSE 0 END AS returned_day_1,
  CASE WHEN retention_7 THEN 1 ELSE 0 END AS returned_day_7,
  CASE WHEN retention_1 THEN 0 ELSE 1 END AS is_at_risk,
  CASE
    WHEN retention_1 THEN 'Returned on day 1'
    ELSE 'At risk: no return on day 1'
  END AS risk_segment
FROM `game-retention-ab.cookie_cats.players_clean`;

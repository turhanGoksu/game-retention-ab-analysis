# Recommendation: keep the first gate at level 30

**Decision:** keep the first gate at level 30, the current version. Do not move it to level 40.

## Why

- **More players come back with the gate at level 30.** Day-7 retention was 19.0% with the gate at level 30 and 18.2% with it at level 40.
  For every 1,000 new players, 3 to 13 more come back on day 7 with the gate at level 30 (95% confidence).
- **At scale this adds up.** Per 1 million installs, that is about 8,200 more players on day 7 (between 3,100 and 13,300).
  Keeping the current version costs nothing.
- **Nothing on the other side of the scale.** Day-1 retention showed no clear difference, and players in both groups played the same number of rounds.
- **A possible reason (not tested):** an early break at level 30 stops players before they get bored, so more of them come back later.

## How sure we are

The evidence is strong: a difference this large would appear by chance in only 0.2% of tests if the gate made no difference.
It also holds after correcting for the fact that we looked at two retention metrics.

Three caveats:

1. **The groups are not split exactly 50/50** (44,700 vs 45,489 players). A gap this large happens by chance less than 1% of the time, and we did not find the cause.
   The data has no platform, country or date, so we could not check whether one group got a different mix of players.
   Even in the worst case, if all the missing players had quit, the gate at level 30 still wins: 1 to 12 more players per 1,000 come back on day 7 (95% confidence).
2. **All players were new.** They installed the game during the test, so existing players may react differently to a change.
3. **There are no dates.** We cannot tell whether the effect grows or fades over time.

## Next steps

1. **Data team:** check the assignment logs for the cause of the uneven split.
2. **Data team:** add each player's install date and their rounds in the first 3 days to the player table.
   This unlocks a trend view in the LiveOps dashboard and a stronger churn model.
3. **LiveOps:** players who do not come back on day 1 are at risk (55% of new players, and only 7% of them return on day 7).
   Before sending them offers at scale, test the offer with a holdout group that gets none.
4. **Next gate test:** choose the main metric and the sample size before the test starts, and judge the result once, at the planned end date.

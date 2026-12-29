# game-retention-ab-analysis

A/B test analysis of the Cookie Cats mobile game: should the first gate move from level 30 to level 40?

## Summary

Cookie Cats is a mobile puzzle game where players reach gates that make them wait or pay before they can continue.
In an A/B test with 90,188 new players, the first gate was moved from level 30 to level 40.
With the gate at level 40, day-7 retention fell from 19.0% to 18.2%: a difference of 0.82 points (95% CI 0.31 to 1.33, p = 0.002), while day-1 retention showed no clear difference. **The gate should stay at level 30.**
Two caveats: the groups were not split exactly 50/50 (a sample ratio mismatch whose cause was not found, although a worst-case check still favours level 30), and all players installed the game during the test, so the result applies to new players.
The repo also contains a churn model that shows how a leaky feature inflates AUC from 0.72 to 0.88, and a Data Studio dashboard for the LiveOps team.

Recommendation for the product team: [docs/recommendation.md](docs/recommendation.md).

Short version as a Kaggle notebook: [Cookie Cats A/B Test: SRM, CIs and a Data Leak](https://www.kaggle.com/code/turhangksu/cookie-cats-a-b-test-srm-cis-and-a-data-leak).

Tools: Python (pandas, SciPy, statsmodels, scikit-learn), BigQuery SQL and Data Studio.

## Dashboard

A Data Studio (formerly Looker Studio) dashboard for the LiveOps team, built on the `players_liveops` BigQuery view.
It shows how many players are at risk of churning, so the team can target them with offers.
A player is at risk if they did not come back on day 1: only 7.2% of them come back on day 7, against 32.8% of players who did.

![LiveOps retention snapshot](images/liveops_dashboard.png)

The data has no dates, so the dashboard is a snapshot, not a trend. A monitoring version needs the install date of each player.
The live dashboard reads from the BigQuery sandbox, which deletes tables after 60 days; the screenshot above keeps a record. To rebuild the data, see [BigQuery](#bigquery).

## Data

The data is not stored in this repository. To get it:

1. Download the dataset from Kaggle: [Mobile Games A/B Testing - Cookie Cats](https://www.kaggle.com/datasets/yufengsui/mobile-games-ab-testing).
2. Unzip it and place `cookie_cats.csv` at `data/raw/cookie_cats.csv`.

## Setup

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## BigQuery

The queries in `sql/` run on BigQuery. The free sandbox (no billing account) is enough.

1. Create a project. This repo uses the project ID `game-retention-ab`; if yours differs, replace it in the queries.
2. Create a dataset named `cookie_cats` (multi-region EU).
3. Create a table named `players_raw` by uploading `data/raw/cookie_cats.csv` with schema auto-detect. It should have 90,189 rows.
4. Run `sql/03_create_players_clean_view.sql` to create the `players_clean` view that later queries read from.
5. Run `sql/07_create_players_liveops_view.sql` to create the `players_liveops` view that the dashboard reads from.

In the sandbox, tables and views expire after 60 days. Repeat steps 3 to 5 to restore them.

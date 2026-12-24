# game-retention-ab-analysis

A/B test analysis of the Cookie Cats mobile game: should the first gate move from level 30 to level 40?

## Summary

_To be written._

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

In the sandbox, tables and views expire after 60 days. Repeat steps 3 and 4 to restore them.

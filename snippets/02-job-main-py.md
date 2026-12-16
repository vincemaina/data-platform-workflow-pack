# The job code

**Use for:** showing the job is ordinary Python, with nothing platform-specific in it.

**jobs/bank_holidays/main.py**

```python
"""UK bank holidays -> BigQuery.

Source: GOV.UK (https://www.gov.uk/bank-holidays.json), free and keyless. It lists every bank
holiday for England and Wales, Scotland and Northern Ireland, a few years back and ahead.

Idempotent: each run REPLACES the whole table with the latest list, so re-runs and retries
never create duplicates.

Env:
  BQ_TABLE   project.dataset.table to load into (required unless --dry-run)

Local test without touching BigQuery:
  python main.py --dry-run
"""

import json
import os
import sys
import urllib.request
from datetime import datetime, timezone

API_URL = "https://www.gov.uk/bank-holidays.json"


def fetch() -> list[dict]:
    req = urllib.request.Request(API_URL, headers={"User-Agent": "data-platform-job"})
    with urllib.request.urlopen(req, timeout=30) as resp:
        data = json.load(resp)

    loaded_at = datetime.now(timezone.utc).isoformat()
    return [
        {
            "holiday_date": event["date"],
            "division": division,
            "title": event["title"],
            "notes": event.get("notes") or None,
            "bunting": bool(event.get("bunting")),
            "loaded_at": loaded_at,
        }
        for division, body in sorted(data.items())
        for event in body["events"]
    ]


def load(rows: list[dict], table_id: str) -> None:
    from google.cloud import bigquery  # imported here so --dry-run needs no GCP libs

    client = bigquery.Client()
    job = client.load_table_from_json(
        rows,
        table_id,
        job_config=bigquery.LoadJobConfig(
            write_disposition=bigquery.WriteDisposition.WRITE_TRUNCATE,
            schema=[
                bigquery.SchemaField("holiday_date", "DATE", mode="REQUIRED"),
                bigquery.SchemaField("division", "STRING", mode="REQUIRED"),
                bigquery.SchemaField("title", "STRING", mode="REQUIRED"),
                bigquery.SchemaField("notes", "STRING"),
                bigquery.SchemaField("bunting", "BOOL", mode="REQUIRED"),
                bigquery.SchemaField("loaded_at", "TIMESTAMP", mode="REQUIRED"),
            ],
        ),
    )
    job.result()  # wait; raises on failure so the Cloud Run execution is marked failed


def main() -> None:
    rows = fetch()
    dates = sorted(r["holiday_date"] for r in rows)
    print(f"Fetched {len(rows)} bank holidays ({dates[0]} to {dates[-1]})")

    if "--dry-run" in sys.argv:
        print(json.dumps(rows[:3], indent=2))
        return

    table_id = os.environ["BQ_TABLE"]
    load(rows, table_id)
    print(f"Loaded {len(rows)} rows into {table_id}")


if __name__ == "__main__":
    main()
```

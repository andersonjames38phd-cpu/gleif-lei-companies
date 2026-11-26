"""LEI Company Lookup - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New UK funds this month
run = client.actor("Turboextract/gleif-lei-companies").call(run_input={
    "countries": [
        "GB"
    ],
    "category": "FUND",
    "registeredWithinDays": 30,
    "maxResults": 200
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("legalName"), item.get("companyNumber"), item.get("legalForm"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")

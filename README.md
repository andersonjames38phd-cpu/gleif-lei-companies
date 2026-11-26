# LEI Company Lookup: GLEIF Legal Entities and New Companies

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/gleif-lei-companies)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20entity-brightgreen)](#pricing)

**Export legal entities from the global LEI register (GLEIF) by country, company name, LEI code or registration date, with legal name, LEI, company number, legal form, status, legal and headquarters address, creation date and renewal date.** Find newly registered companies or verify entities for KYC. No API key.

In one test, 421 US entities got a new LEI in the last 7 days. The most common legal form was the limited liability company.

**Try it now →** [apify.com/Turboextract/gleif-lei-companies](https://apify.com/Turboextract/gleif-lei-companies)

---

## Why this exists

- The GLEIF search site has no simple export by date and country.
- Legal form codes need a second lookup to get readable names.
- Company data platforms charge $100+ a month.
- KYC and sales teams need new and verified entities in one sheet.

---

## Who this is for

- **Compliance and KYC teams** verifying counterparties
- **Banks and fintechs** checking legal names and company numbers
- **Sales teams** finding companies that just got an LEI, often before trading or raising funds
- **Data teams** enriching company records with official identifiers
- **Researchers** studying fund and company registrations

---

## What you get

```json
{
  "lei": "254900NH3VVXJS2VVT62",
  "legalName": "TCW IG ABF Aggregator, LP",
  "url": "https://search.gleif.org/#/record/254900NH3VVXJS2VVT62",
  "companyNumber": "10816896",
  "registerId": "RA000602",
  "jurisdiction": "US-DE",
  "legalFormCode": "T91T",
  "legalForm": "Limited Partnership",
  "category": "GENERAL",
  "entityStatus": "ACTIVE",
  "creationDate": "2026-10-23",
  "legalStreet": "C/O National Registered Agents, Inc., 1209 Orange Street",
  "legalCity": "Wilmington",
  "legalRegion": "US-DE",
  "legalPostalCode": "19801",
  "legalCountry": "US",
  "hqCity": "Los Angeles",
  "hqCountry": "US",
  "leiRegistrationDate": "2026-11-25",
  "leiNextRenewal": "2027-11-25",
  "leiStatus": "ISSUED"
}
```

The sample is shortened. Rows also include other names, full headquarters address, last update, corroboration level and managing LOU.

---

## How it works

```mermaid
flowchart LR
    A[Countries] --> D[GLEIF public API]
    B[Company names] --> D
    C[LEI codes] --> D
    D --> E[Legal form names]
    E --> F[Legal entity rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Countries**, like `US` or `GB`, or **Company name** words.
3. Set **LEI registered within days** (default 7) or 0 for all.
4. Optional: pick an **Entity category**, like Funds.
5. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~gleif-lei-companies/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"countries": ["GB"], "category": "FUND", "registeredWithinDays": 30, "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/gleif-lei-companies").call(run_input={"leis": ["5493001KJTIIGC8Y1R12"], "registeredWithinDays": 0})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["legalName"], row["companyNumber"], row["entityStatus"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `countries` | – | Two-letter codes of the legal address |
| `searchQueries` | – | Words in the company name |
| `leis` | – | Exact LEI codes to look up |
| `registeredWithinDays` | 7 | Only LEIs issued in the last N days |
| `category` | any | General, fund, branch, sole proprietor, government |
| `onlyActive` | true | Skip inactive entities |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per entity delivered.** 1,000 entities cost $0.50.

| Option | 1,000 entities |
|---|---|
| **LEI Company Lookup** | **$0.50** |
| Company data platforms | $100+ a month |

---

## Common use cases

- **New company leads**: entities that got an LEI this week, by country
- **KYC checks**: confirm legal name, company number and status from an LEI
- **Fund tracking**: newly registered funds in a jurisdiction
- **Data enrichment**: add LEI, legal form and address to your CRM
- **Renewal monitoring**: entities with lapsing LEIs

---

## Tips for best results

- Country codes are ISO two-letter codes, like `US`, `GB`, `DE`, `FR` or `NL`.
- Set **LEI registered within days** to 0 when searching by name or LEI.
- `companyNumber` is the ID in the local business register, like a Companies House number.
- Newest LEIs come first, so a daily run catches every new entity.

---

## Pairs well with

- [UK New Companies](https://apify.com/Turboextract/uk-new-companies): new UK company incorporations
- [New Business Registrations](https://apify.com/Turboextract/new-business-registrations): new US business filings
- [Global Sanctions Screening](https://apify.com/Turboextract/global-sanctions-screening): screen entities against sanctions lists

---

## FAQ

**Do I need a GLEIF key?** No. The actor uses GLEIF's free public API.

**What is an LEI?** A 20-character Legal Entity Identifier that companies need to trade securities and report to regulators.

**Does it include phone numbers or emails?** No. The LEI register holds legal and address data only.

**How fresh is the data?** GLEIF publishes updates several times a day. The actor reads them live.

**Is it legal?** LEI data is open data under the CC0 license.

---

## SEO keywords

LEI lookup, GLEIF API export, legal entity identifier search, new company registrations, KYC company verification, company number lookup, LEI database CSV, fund registrations, business entity data

---

## Support

- Actor page: https://apify.com/Turboextract/gleif-lei-companies
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.

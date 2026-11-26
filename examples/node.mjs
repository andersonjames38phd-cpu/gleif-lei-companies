// LEI Company Lookup - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New US entities this week
const run = await client.actor('Turboextract/gleif-lei-companies').call({
    "countries": [
        "US"
    ],
    "registeredWithinDays": 7,
    "maxResults": 500
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.legalName, item.companyNumber, item.legalForm);
}

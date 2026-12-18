<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Meqasa Scraper API by Piloterr – scrape Meqasa data as JSON" width="100%"></a>
</p>

# Meqasa Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Meqasa Scraper API** lets you extract public data from Meqasa as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Meqasa Property API** — Read one Meqasa property.
- **Meqasa Search API** — List houses for sale on Meqasa.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Meqasa Property API](#meqasa-property-api) | `/v2/meqasa/property` | 100 | Read one Meqasa property. Pass the property URL for price, place, beds, and description. |
| [Meqasa Search API](#meqasa-search-api) | `/v2/meqasa/search` | 100 | List houses for sale on Meqasa. Pass a place or a search URL for price, beds, and agent. |

## Table of contents

- [How it works](#how-it-works)
- [Meqasa Property API](#meqasa-property-api)
- [Meqasa Search API](#meqasa-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Meqasa Property API

Read one Meqasa property. Pass the property URL for price, place, beds, and description.

`GET | POST https://api.piloterr.com/v2/meqasa/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Meqasa property URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/meqasa/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://meqasa.com/house-for-sale-at-East-Legon-Hills-472067",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type MeqasaProperty = {
  id?: string;
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  images?: string[];
  bedrooms?: number;
  currency?: string;
  location?: string;
  bathrooms?: number;
  agent_name?: string;
  description?: string;
  price_display?: string;
  property_type?: string;
};

const params = new URLSearchParams({
  "query": "https://meqasa.com/house-for-sale-at-East-Legon-Hills-472067",
});

const response = await fetch(`https://api.piloterr.com/v2/meqasa/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as MeqasaProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/meqasa/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://meqasa.com/house-for-sale-at-East-Legon-Hills-472067"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "472067",
  "url": "https://meqasa.com/house-for-sale-at-East-Legon-Hills-472067",
  "name": "5 bedroom house for sale at East Legon Hills",
  "image": "https://dve7rykno93gs.cloudfront.net/temp/temp/47206700b",
  "price": 5458204,
  "images": [
    "https://dve7rykno93gs.cloudfront.net/temp/temp/47206700b",
    "https://dve7rykno93gs.cloudfront.net/temp/temp/47206701b"
  ],
  "bedrooms": 5,
  "currency": "GHS",
  "location": "Accra, East Legon Hills",
  "bathrooms": 5,
  "agent_name": "Alive Properties Ltd",
  "description": "Magnificent and Newly Built 5 Bedroom House with Swimming Pool for sale at East Legon Hills. All the rooms are en-suite . Property Detail…",
  "price_display": "GH₵ 5,458,204",
  "property_type": "House"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `images` | string[] |  |
| `bedrooms` | integer |  |
| `currency` | string |  |
| `location` | string |  |
| `bathrooms` | integer |  |
| `agent_name` | string |  |
| `description` | string |  |
| `price_display` | string |  |
| `property_type` | string |  |

## Meqasa Search API

List houses for sale on Meqasa. Pass a place or a search URL for price, beds, and agent.

`GET | POST https://api.piloterr.com/v2/meqasa/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Place or a Meqasa search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/meqasa/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "ghana",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type MeqasaSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    bedrooms?: number;
    currency?: string;
    location?: string;
    bathrooms?: number;
    posted_at?: string;
    agent_name?: string;
    description?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "ghana",
});

const response = await fetch(`https://api.piloterr.com/v2/meqasa/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as MeqasaSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/meqasa/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "ghana"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "472067",
      "url": "https://meqasa.com/house-for-sale-at-East-Legon-Hills-472067",
      "name": "5 bedroom house for sale in East Legon Hills",
      "image": "https://dve7rykno93gs.cloudfront.net/temp/out/472067b",
      "price": 5458204,
      "bedrooms": 5,
      "currency": "GHS",
      "location": "East Legon Hills",
      "bathrooms": 5,
      "posted_at": "Today",
      "agent_name": "Alive Properties Ltd",
      "description": "Magnificent and Newly Built 5 Bedroom House with Swimming Pool for sale at East Legon Hills. All the rooms a...",
      "price_display": "GH₵5,458,204"
    }
  ],
  "pagination": {
    "next": "https://meqasa.com/houses-for-sale-in-ghana?page=2",
    "page": 1,
    "per_page": 37,
    "total_pages": 571,
    "total_results": 9121
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].bedrooms` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].bathrooms` | integer |  |
| `results[].posted_at` | string |  |
| `results[].agent_name` | string |  |
| `results[].description` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Meqasa plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Meqasa?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/meqasa/property` **100**, `/v2/meqasa/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Meqasa API return?

Each endpoint returns structured JSON: **Meqasa Property** — `id`, `url`, `name`, `image`, `price`, `images`; **Meqasa Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Meqasa is a trademark of its respective owner. This repository is not affiliated with or endorsed by Meqasa. Examples are released under the MIT license.</sub>

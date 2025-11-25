# Experience Cloud AI Service Agent — E‑Commerce Integration (Beeceptor Mock Backend)

This project showcases integrating a Salesforce AI service agent with an external backend system from a Lightning Experience Cloud site. The agent uses Apex callouts to retrieve product information from a mock e‑commerce API (Beeceptor) and answers customer questions such as product availability and pricing.

Live site: https://orgfarm-dcda1f4e05-dev-ed.develop.my.site.com/s/

## How end users interact with the agent

- On the Experience Cloud site, look for the messaging button at the bottom-right of the page.
- Click the button to open the chat.
- Start the conversation with the AI agent.

That’s all the user needs to do to interact with the agent.

---

## Architecture Overview

- Channel: Salesforce Experience Cloud site with Messaging for Web/In‑App enabled.
- AI Layer: AI service agent (configured in Salesforce) receives user messages and delegates retrieval tasks.
- Integration Layer: Apex classes perform HTTP callouts to an external API endpoint (Beeceptor) that mimics a retail backend.
- Data Flow:
  1. Customer asks about available products.
  2. AI agent routes the intent to an Apex action.
  3. Apex calls Beeceptor mock endpoints (e.g., /products, /products/{id}).
  4. JSON response is parsed and summarized.
  5. The agent returns a natural-language answer in the chat.

This pattern demonstrates a clean separation between conversational intent handling and backend data retrieval/orchestration.

---

## Repository Map (Key Files)

Apex classes used by the agent to call the external API and support testing:

- force-app/main/default/classes/ProductRetriever.cls  
  - Performs HTTP GET callouts (all products and single product).
  - Parses JSON and encapsulates error handling.
- force-app/main/default/classes/ProductRetriever.cls-meta.xml

- force-app/main/default/classes/ProductInventoryAction.cls  
  - Orchestrates retrieval from ProductRetriever and shapes responses for the agent.
- force-app/main/default/classes/ProductInventoryAction.cls-meta.xml

- force-app/main/default/classes/ProductRetrieverCalloutMock.cls  
  - HttpCalloutMock for list retrieval tests; returns representative JSON.
- force-app/main/default/classes/ProductRetrieverCalloutMock.cls-meta.xml

- force-app/main/default/classes/SingleProductRetrieverCalloutMock.cls  
  - HttpCalloutMock for single product retrieval tests.
- force-app/main/default/classes/SingleProductRetrieverCalloutMock.cls-meta.xml

- force-app/main/default/classes/ProductRetrieverTest.cls  
  - Unit tests covering success and error paths for callouts and parsing.
- force-app/main/default/classes/ProductRetrieverTest.cls-meta.xml

Additional project files:
- sfdx-project.json (project config)
- scripts/apex/hello.apex
- scripts/soql/account.soql

---

## Beeceptor Mock API

This project uses Beeceptor to mock a backend e‑commerce API.

- Example base URL: https://<your-subdomain>.beeceptor.com
- Example routes:
  - GET /products — returns a list of product objects
  - GET /products/{id} — returns a single product by id

Example payloads your mocks can return (note, this is not what my mock endpoint returns, it is just an example):
- List (GET /products)
  [
    {
      "id": "SKU-1001",
      "name": "Classic Tee",
      "category": "Tops",
      "price": 19.99,
      "availability": "In Stock"
    },
    {
      "id": "SKU-2002",
      "name": "Slim Fit Jeans",
      "category": "Bottoms",
      "price": 49.99,
      "availability": "Low Stock"
    }
  ]

- Single (GET /products/SKU-1001)
  {
    "id": "SKU-1001",
    "name": "Classic Tee",
    "category": "Tops",
    "price": 19.99,
    "availability": "In Stock",
    "description": "Soft cotton tee available in multiple colors."
  }

Notes:
- Salesforce callouts require the domain to be allowed (Remote Site Settings) or configured via a Named Credential.
- CORS/browser concerns do not apply to server-side Apex callouts but SSL validity of the endpoint does.

---

## Salesforce Configuration

1. Allow the Beeceptor Endpoint
   - Option A: Remote Site Settings
     - Add a Remote Site setting with the Beeceptor base URL.
   - Option B (recommended for production): Named Credential
     - Create a Named Credential with the Beeceptor base URL (and auth scheme if needed for real backends).

2. Messaging/Agent Setup
   - Enable Messaging for Web/In‑App for the Experience Cloud site.
   - Route the site’s messaging channel to your AI agent.
   - Ensure the agent is active and associated with the channel.

3. Experience Cloud Site
   - Publish the site.
   - Configure Guest/Authenticated user access according to your requirements.
   - Verify the messaging button is visible on the site.

4. Permissions
   - If a Permission Set governs access to Apex classes or Named Credentials, assign it to the integration/agent user context.

---

## Deployment and Validation

Use Salesforce CLI (sf) to deploy and test. Per org policies, prefer MCP tools if available; otherwise use sf CLI.

- Deploy metadata
  sf project deploy start -d force-app

- Run Apex tests
  sf apex run test --tests ProductRetrieverTest

- Validate end-to-end
  - Open the Experience Cloud site.
  - Click the messaging button (bottom-right).
  - Ask, “What products are available?” or “Do you have (name of product)?”
  - Confirm the agent replies with data derived from the Beeceptor mocks.

---

## Usage Scenarios

- General availability:
  - User: “What products are available?”
  - Behavior: Agent invokes ProductInventoryAction → ProductRetriever.getProductCategories() → summarizes list (product categories, stock quantities, sizes).

- Specific product:
  - User: “Do you have (name of product)?”
  - Behavior: Agent calls ProductRetriever.getSingleProductCategory("name of product") → returns stock quantity, sizes, etc.

- Error/fallback:
  - If Beeceptor is down or returns malformed JSON, the agent provides a friendly fallback message indicating it cannot retrieve product data right now.

---

## Error Handling Strategy

- Network/5xx errors:
  - Guarded by try/catch in Apex and surfaced as a user-friendly message via the agent.
- 404/missing items:
  - Agent indicates the product cannot be found and may suggest checking the identifier.
- Malformed payloads:
  - Defensive JSON parsing with null checks; returns a graceful fallback response.

---

## Extensibility

- Replace Beeceptor with a real backend:
  - Switch to a Named Credential using OAuth/JWT.
  - Update ProductRetriever endpoints and add authentication headers.
- Additional intents:
  - Categories, price ranges, stock by location, size/color variants.
  - Extend ProductInventoryAction to route new intents and update ProductRetriever accordingly.
- Observability:
  - Add Platform Events/Custom Logs for callout latency, error rates, and payload snapshots (excluding sensitive data).

---

## Security Considerations

- Use the principle of least privilege for the integration/agent user.
- Never hardcode secrets; use Named Credentials for credentials and endpoints in production environments.
- Validate and sanitize all external data before surfacing to users.

---

## Development Notes

- Code structure follows standard sfdx project layout.
- Unit tests use HttpCalloutMock to ensure deterministic behavior and fast feedback.
- Keep JSON schemas for Beeceptor responses aligned with Apex parsing models to avoid runtime errors.

---


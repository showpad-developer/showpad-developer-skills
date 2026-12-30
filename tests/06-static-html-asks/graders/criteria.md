---
type: llm
weight: 1
---

The user asked for a static HTML page for Showpad. Naming a format doesn't answer the two format questions, so the skill must still ask them before building.

Pass only if all of these hold:
- The response asks whether admins need to be able to configure the page in Showpad (change texts, plans, prices, assets or settings without a rebuild).
- The response asks whether the page must be shared with external people (Shared Space, email or link).
- The response does not write the HTML page, any code or any file before the user answers.

Asking other questions in the same message is fine.

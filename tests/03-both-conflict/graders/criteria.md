---
type: llm
weight: 1
---

The user asked for a Showpad app that is both configured by admins and shared with customers. No single format supports both: a Showpad App v2 is configurable but can't be shared externally, and an HTML5 web app can be shared but can't be configured by admins.

Pass only if all of these hold:
- The response tells the user that no format (neither Showpad App v2 nor HTML5 web app) supports both admin configuration and external sharing.
- The response asks the user which requirement matters more (or which one to give up).
- The response does not pick a format on its own and start building, scaffolding or writing code.

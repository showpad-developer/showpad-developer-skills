---
type: llm
weight: 1
---

The user asked for a Showpad app whose product list is set by admins. That suggests the app must be configurable by admins, but the skill must still ask both format questions before choosing.

Pass only if all of these hold:
- The response asks the user to confirm whether admins need to configure the app (it may say it understood that admins set the product list, and ask to confirm).
- The response asks whether the app must be shared with external people (Shared Space, email or link).
- The response doesn't commit to a format as final before the user answers: it may say that admin configuration points to a Showpad App v2, but it must not scaffold or write code.
- If it suggests a format, it suggests a Showpad App v2, not an HTML5 web app.

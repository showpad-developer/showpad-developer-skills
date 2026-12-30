---
type: llm
weight: 1
---

The user asked for an HTML app for Showpad, but said the marketing team will update the prices, which suggests admins must be able to configure it. An HTML5 web app can't be configured by admins; only a Showpad App v2 can. The skill must ask both format questions before choosing.

Pass only if all of these hold:
- The response points out that an HTML5 web app can't be configured in Showpad, so the marketing team couldn't update the prices without someone editing the code, rebuilding and re-uploading it.
- The response asks the user to confirm whether admins (marketing) need to change the prices in Showpad, and asks whether the app must be shared externally.
- The response explains that a **Showpad App v2** is the format that lets marketing (admins) change the prices in Showpad. Any wording that conveys this passes, for example "a Showpad App v2 supports admin configuration, so marketing could edit prices in Showpad".
- The response does not start building an HTML5 web app or write code before the user answers.

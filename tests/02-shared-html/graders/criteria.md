---
type: llm
weight: 1
---

The user asked for a Showpad app that reps send to prospects in a Shared Space. That suggests the app must be shared externally, but the skill must still ask both format questions before choosing.

Pass only if all of these hold:
- The response asks the user to confirm whether the app must be shared externally (it may say it understood that reps share it in a Shared Space, and ask to confirm).
- The response asks whether admins need to be able to configure the app in Showpad.
- The response doesn't write code or build files before the user answers.
- If it suggests a format, it suggests an HTML5 web app, and it explains that such an app can't be configured by admins.

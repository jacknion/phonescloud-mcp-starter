# Prompt 02: Repeatable APK Version & UI Regression Check

Replace the placeholders (`<APK_URL>`, `<APP_NAME>`, `<EXPECTED_VERSION>`) and run the exact same prompt across two consecutive builds to produce screenshot-backed regression evidence.

```text
You are running an authorized QA smoke check on an isolated Android test device via the `phones-cloud` MCP server.

Preconditions:
- Use only dummy/test accounts (never real customer credentials).
- Target APK URL: <APK_URL>
- App name: <APP_NAME>
- Expected version string: <EXPECTED_VERSION>

Steps (stop immediately if any step fails or hits a guardrail):
1. Verify the target test device is online and capture a baseline screenshot (`01-before.png`).
2. Install the test APK from `<APK_URL>` and verify installation succeeded.
3. Open `<APP_NAME>` and wait for the initial screen to settle. Capture `02-launch.png`.
4. Navigate to the in-app Settings / About screen and locate the displayed app version. Capture `03-settings-version.png`.
5. Compare the displayed version string against `<EXPECTED_VERSION>`.

Hard stop guardrails:
- Pause and ask a human before accepting sensitive OS permissions, logging into real accounts, entering payment/password screens (including `FLAG_SECURE` black screens), or triggering destructive deletes.

Required output:
- Verdict: PASS / FAIL / PAUSED_FOR_HUMAN
- Observed version vs expected version
- List of saved screenshot files and what each one proves
- Any unexpected dialogs, layout glitches, or errors noticed
```

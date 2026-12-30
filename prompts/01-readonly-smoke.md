# Prompt 01: Read-Only Smoke Check (Start Here)

Use this prompt first to confirm your MCP connection works on a real Android device **without performing any taps or mutations**.

```text
You are connected to an isolated Android test device via the `phones-cloud` MCP server.

STRICT MODE: READ-ONLY. Do NOT tap, swipe, type, install apps, or modify device settings.

Run these 3 steps and report concisely:
1. List available devices and confirm which device ID is online.
2. Capture 1 screenshot of the current screen.
3. Summarize what is currently visible on screen (foreground app or home screen, any blocking dialogs/popups, and whether the device looks ready for a clean test run).

Output format:
- Device ID:
- Status:
- Visible screen summary:
- Ready for test run (yes/no + reason):
```

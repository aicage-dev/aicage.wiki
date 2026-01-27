# How to debug

Two common ways to get a shell inside the image:

## 1) Override the entrypoint

This starts a shell as root before the entrypoint runs.

```bash
aicage --entrypoint bash -- <agent>
```

You are in the image as root, with the entrypoint skipped.

## 2) Override the agent start command

This still runs the entrypoint, sets up the user, and drops you into a shell instead of starting
an agent.

```bash
aicage -e AICAGE_ENTRYPOINT_CMD=bash -- <agent>
```

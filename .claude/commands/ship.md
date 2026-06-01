---
description: Phase 7 — release (mandatory security gate, asks before side effects)
argument-hint: [version, e.g. v1.2.0]
---
Use the **sdlc-ship** skill. Require review to be passing. Run the **security-scan** gate
first (a failing scan blocks the ship). Generate Ukrainian release notes. Prepare commit/tag/PR
but ASK for explicit confirmation before executing them. Version: $ARGUMENTS

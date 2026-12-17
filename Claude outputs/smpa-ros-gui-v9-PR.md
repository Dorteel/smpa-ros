# GUI v9: Dialogue connected to SMPA's merged cognitive nodes (draft)

Base: `main` (0479bc2). Branch: `gui/dialogue-cognitive-nodes`. **Draft; do not merge yet.**

## Summary
- Replays GUI v5–v8 and the NaN fix onto `main`, then moves the package to `gui/` (ROS package `smpa_gui` unchanged).
- Dialogue steps call `/smpa/sense|model|plan|act` with SMPA's own contracts; Act needs local approval; failures show SMPA's recorded reason; retry from the failed stage.
- Confirmed robot run start/stop (`StartSmpa`/`StopSmpa`) and model loading (`LoadModel`).
- Read-only stage records and world-model history; Sense/Model/Plan/Act views marked RECORDED, stage servers marked LIVE.
- Conversation backend and history unchanged (messages still go through SMPA's conversation server).
- Only `gui/` changed. Cognitive nodes, interfaces, MemoryManager and inference are untouched.

## Tests (cloud container, SMPA main workspace sourced)
`cd gui && SMPA_GUI_BROWSER_PYTHON=python3 ./test_gui.sh --browser` → 209 passed, 76 passed.
Not run: real `smpa_control`/sense/plan/act stages, real models, the workstation, a robot.

## Remaining SMPA dependencies
See `gui/SMPA_CONTRACTS.md` C13.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01TQArHBSyxZS2HP9MGqsusV

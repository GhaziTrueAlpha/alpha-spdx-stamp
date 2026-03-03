# SpdxStamp: SPDX license header checker and stamper

> Open-source repos fail license audits because new source files quietly ship without SPDX identifiers. SpdxStamp walks a project tree, checks that supported files carry the expected SPDX header in their first ten lines, and can stamp missing headers with the right comment style while respecting shebangs, CRLF line endings, and UTF-8 BOMs.

**Stack:** Nim

**Status:** v0.14.0 development checkpoint (2026-03-03)

## Recent checkpoints
- v0.9.0 (2025-01-05): implement stamp mode with dry-run reporting
- v0.10.0 (2025-02-19): add --ignore parsing and deterministic sorted file traversal
- v0.11.0 (2025-02-28): tighten preserve shebang lines and line endings and strip closing comment tokens implementation notes in...
- v0.12.0 (2026-02-17): preserve shebang lines and line endings and strip closing comment tokens
- v0.13.0 (2026-02-21): refine polish CLI error handling, ignore validation, and stamped summaries implementation notes in DEVLOG
- v0.14.0 (2026-03-03): clarify spdx_stamp.nim design notes ahead of v0.15.0

## Next milestone
- v0.15.0: polish CLI error handling, ignore validation, and stamped summaries

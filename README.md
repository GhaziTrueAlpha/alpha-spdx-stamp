# SpdxStamp: SPDX license header checker and stamper

> Open-source repos fail license audits because new source files quietly ship without SPDX identifiers. SpdxStamp walks a project tree, checks that supported files carry the expected SPDX header in their first ten lines, and can stamp missing headers with the right comment style while respecting shebangs, CRLF line endings, and UTF-8 BOMs.

**Stack:** Nim

**Status:** v0.19.0 development checkpoint (2026-09-21)

## Recent checkpoints
- v0.14.0 (2026-03-03): clarify spdx_stamp.nim design notes ahead of v0.15.0
- v0.15.0 (2026-05-24): polish CLI error handling, ignore validation, and stamped summaries
- v0.16.0 (2026-05-26): capture add unit tests for SPDX detection and comment style mapping implementation notes in DEVLOG
- v0.17.0 (2026-06-10): document add unit tests for SPDX detection and comment style mapping implementation notes in DEVLOG
- v0.18.0 (2026-09-10): add unit tests for SPDX detection and comment style mapping
- v0.19.0 (2026-09-21): polish test shebang stamping CRLF preservation and ignored directory pruning implementation notes in DEVLOG

## Next milestone
- v0.20.0: test shebang stamping CRLF preservation and ignored directory pruning

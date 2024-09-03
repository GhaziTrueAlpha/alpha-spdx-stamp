# SpdxStamp: SPDX license header checker and stamper

> Open-source repos fail license audits because new source files quietly ship without SPDX identifiers. SpdxStamp walks a project tree, checks that supported files carry the expected SPDX header in their first ten lines, and can stamp missing headers with the right comment style while respecting shebangs, CRLF line endings, and UTF-8 BOMs.

**Stack:** Nim

**Status:** v0.8.0 development checkpoint (2024-09-03)

## Recent checkpoints
- v0.3.0 (2021-01-31): review add recursive file collection that prunes ignored directories implementation notes in DEVLOG
- v0.4.0 (2023-09-18): add recursive file collection that prunes ignored directories
- v0.5.0 (2023-09-26): expand add spdx_stamp CLI check mode with expected license validation implementation notes in DEVLOG
- v0.6.0 (2024-08-27): add spdx_stamp CLI check mode with expected license validation
- v0.7.0 (2024-08-29): refine implement stamp mode with dry-run reporting implementation notes in DEVLOG
- v0.8.0 (2024-09-03): record implement stamp mode with dry-run reporting implementation notes in DEVLOG

## Next milestone
- v0.9.0: implement stamp mode with dry-run reporting

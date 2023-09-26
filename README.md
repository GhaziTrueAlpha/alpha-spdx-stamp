# SpdxStamp: SPDX license header checker and stamper

> Open-source repos fail license audits because new source files quietly ship without SPDX identifiers. SpdxStamp walks a project tree, checks that supported files carry the expected SPDX header in their first ten lines, and can stamp missing headers with the right comment style while respecting shebangs, CRLF line endings, and UTF-8 BOMs.

**Stack:** Nim

**Status:** v0.5.0 development checkpoint (2023-09-26)

## Recent checkpoints
- v0.1.0 (2020-01-13): add comment style mapping and SPDX header detection core
- v0.2.0 (2021-01-23): add basic header stamping helper for missing SPDX lines
- v0.3.0 (2021-01-31): review add recursive file collection that prunes ignored directories implementation notes in DEVLOG
- v0.4.0 (2023-09-18): add recursive file collection that prunes ignored directories
- v0.5.0 (2023-09-26): expand add spdx_stamp CLI check mode with expected license validation implementation notes in DEVLOG

## Next milestone
- v0.6.0: add spdx_stamp CLI check mode with expected license validation

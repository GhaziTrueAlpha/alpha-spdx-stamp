# SpdxStamp: SPDX license header checker and stamper

> Open-source repos fail license audits because new source files quietly ship without SPDX identifiers. SpdxStamp walks a project tree, checks that supported files carry the expected SPDX header in their first ten lines, and can stamp missing headers with the right comment style while respecting shebangs, CRLF line endings, and UTF-8 BOMs.

**Stack:** Nim

**Status:** v0.3.0 development checkpoint (2021-01-31)

## Recent checkpoints
- v0.1.0 (2020-01-13): add comment style mapping and SPDX header detection core
- v0.2.0 (2021-01-23): add basic header stamping helper for missing SPDX lines
- v0.3.0 (2021-01-31): review add recursive file collection that prunes ignored directories implementation notes in DEVLOG

## Next milestone
- v0.4.0: add recursive file collection that prunes ignored directories

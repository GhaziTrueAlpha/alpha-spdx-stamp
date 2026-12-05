# SpdxStamp: SPDX license header checker and stamper

Open-source repos fail license audits because new source files quietly ship without SPDX identifiers. SpdxStamp walks a project tree, checks that supported files carry the expected SPDX header in their first ten lines, and can stamp missing headers with the right comment style while respecting shebangs, CRLF line endings, and UTF-8 BOMs.

**Stack:** Nim  
**Edition:** Public  
**Maintainer:** Alpha Insiders

## Features
- Checks a directory tree for missing or mismatched SPDX-License-Identifier headers
- Stamps missing headers using per-extension comment prefixes for hash, slash, percent, and SQL comment styles
- Preserves shebang lines, CRLF line endings, and UTF-8 BOM bytes when inserting headers
- Prunes ignored directories such as .git, vendor, and node_modules without external dependencies

## Quick start
```bash
nim c -r src/spdx_stamp.nim check ./src --id MIT; nim c -r src/spdx_stamp.nim stamp ./src --id MIT --dry-run; nim c -r tests/test_core.nim
```

## Project layout
- `CHANGELOG.md`
- `LICENSE`
- `README.md`
- `VERSION`
- `docs/DEVLOG.md`
- `src/spdx_stamp.nim`
- `src/spdxcore.nim`
- `tests/test_core.nim`

## Versioning
This repository follows a versioned commit timeline: each commit in the history records a concrete milestone, starting from 0.1.0 up to v1.0.0. See `CHANGELOG.md` for the full release timeline.

## License
MIT © 2026 Alpha Insiders

import std/[unittest, os, strutils, algorithm]
import ../src/spdxcore

suite "spdxcore":
  test "detectSpdx finds identifier within first ten lines":
    let content = "#!/usr/bin/env python\n# SPDX-License-Identifier: MIT\nprint(1)\n"
    check detectSpdx(content) == "MIT"

  test "detectSpdx scans header comments and strips closing tokens":
    let content = "/*\n * Copyright 2026\n * SPDX-License-Identifier: Apache-2.0 */\nint x;\n"
    check detectSpdx(content) == "Apache-2.0"

  test "detectSpdx ignores headers beyond line ten":
    var lines = newSeq[string]()
    for i in 0 ..< 11: lines.add("# filler")
    lines.add("# SPDX-License-Identifier: BSD-3-Clause")
    check detectSpdx(lines.join("\n")) == ""

  test "commentPrefix maps common extensions case-insensitively":
    check commentPrefix(".ps1") == "# "
    check commentPrefix(".ZIG") == "// "
    check commentPrefix(".erl") == "% "
    check commentPrefix(".bin") == ""

  test "stampContent inserts after shebang and preserves CRLF":
    let content = "#!/bin/sh\r\necho hi\r\n"
    check stampContent(content, "# ", "MIT") == "#!/bin/sh\r\n# SPDX-License-Identifier: MIT\r\necho hi\r\n"

  test "stampContent prepends when no shebang exists":
    check stampContent("echo hi\n", "# ", "Apache-2.0") == "# SPDX-License-Identifier: Apache-2.0\necho hi\n"

  test "stampContent preserves BOM and handles empty and shebang-only files":
    let bom = utf8Bom
    check stampContent(bom & "print(1)\n", "# ", "MIT") == bom & "# SPDX-License-Identifier: MIT\nprint(1)\n"
    check stampContent("", "# ", "MIT") == "# SPDX-License-Identifier: MIT\n"
    check stampContent("#!/bin/sh", "# ", "MIT") == "#!/bin/sh\n# SPDX-License-Identifier: MIT\n"
    check stampContent(bom, "# ", "MIT") == bom & "# SPDX-License-Identifier: MIT\n"

  test "collectFiles prunes ignored directories":
    let root = getTempDir() / ("spdx-test-" & $getCurrentProcessId())
    createDir(root / "src")
    createDir(root / "vendor")
    writeFile(root / "src" / "a.py", "print(1)\n")
    writeFile(root / "vendor" / "skip.py", "print(2)\n")
    var files: seq[string] = @[]
    collectFiles(root, @["vendor"], files)
    files.sort()
    check files.len == 1
    check files[0].endsWith("a.py")
    removeDir(root)

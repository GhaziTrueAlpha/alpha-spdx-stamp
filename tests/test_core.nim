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

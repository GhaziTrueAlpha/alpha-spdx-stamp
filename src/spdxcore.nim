import std/[os, strutils]

const spdxTag* = "SPDX-License-Identifier:"
const defaultIgnores* = @[".git", "vendor", "node_modules", "dist", "build", "__pycache__"]

proc commentPrefix*(ext: string): string =
  case ext.toLowerAscii
  of ".ps1", ".psm1", ".py", ".rb", ".sh", ".yml", ".yaml", ".toml", ".nim", ".cfg", ".ini", ".tf": "# "
  of ".js", ".jsx", ".ts", ".tsx", ".c", ".h", ".cpp", ".hpp", ".cs", ".java", ".go", ".rs", ".zig", ".sol", ".kt", ".swift": "// "
  of ".erl", ".hrl", ".ex", ".exs": "% "
  of ".sql", ".lua", ".hs": "-- "
  else: ""

proc detectSpdx*(content: string): string =
  var count = 0
  for rawLine in content.splitLines():
    inc count
    if count > 10: break
    let line = rawLine.strip()
    let idx = line.find(spdxTag)
    if idx >= 0:
      let rest = line[idx + spdxTag.len .. ^1].strip()
      let parts = rest.splitWhitespace()
      if parts.len > 0: return parts[0]
  return ""

proc stampContent*(content, prefix, id: string): string =
  let header = prefix & spdxTag & " " & id & "\n"
  return header & content

proc collectFiles*(dir: string, ignores: seq[string], outFiles: var seq[string]) =
  for kind, path in walkDir(dir):
    let name = extractFilename(path)
    case kind
    of pcDir:
      if name notin ignores: collectFiles(path, ignores, outFiles)
    of pcFile:
      outFiles.add(path)
    else:
      discard

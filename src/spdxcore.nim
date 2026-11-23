import std/[os, strutils]

const spdxTag* = "SPDX-License-Identifier:"
const utf8Bom* = "\xEF\xBB\xBF"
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
      var rest = line[idx + spdxTag.len .. ^1].strip()
      if rest.len >= 2 and rest.endsWith("*/"):
        rest = rest[0 ..< rest.len - 2].strip()
      if rest.len >= 3 and rest.endsWith("-->"):
        rest = rest[0 ..< rest.len - 3].strip()
      let parts = rest.splitWhitespace()
      if parts.len > 0: return parts[0]
  return ""

proc stampInner(content, prefix, id: string): string =
  let nl = if "\r\n" in content: "\r\n" else: "\n"
  let header = prefix & spdxTag & " " & id & nl
  if content.startsWith("#!"):
    let idx = content.find('\n')
    if idx < 0:
      return content & nl & header
    let rest = if idx + 1 < content.len: content[idx + 1 .. ^1] else: ""
    return content[0 .. idx] & header & rest
  return header & content

proc stampContent*(content, prefix, id: string): string =
  if content.startsWith(utf8Bom) and content.len > utf8Bom.len:
    return utf8Bom & stampInner(content[utf8Bom.len .. ^1], prefix, id)
  if content == utf8Bom:
    return content & prefix & spdxTag & " " & id & "\n"
  return stampInner(content, prefix, id)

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

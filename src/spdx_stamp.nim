import std/[os, strutils, algorithm]
import spdxcore

proc usage() =
  echo "usage: spdx-stamp check <dir> [--id MIT] [--ignore vendor,.git]"
  echo "       spdx-stamp stamp <dir> --id MIT [--dry-run] [--ignore vendor,.git]"

proc parseIgnoreList(value: string, ignores: var seq[string]) =
  for part in value.split(','):
    let clean = part.strip()
    if clean.len > 0 and clean notin ignores:
      ignores.add(clean)

proc main() =
  let args = commandLineParams()
  if args.len < 2:
    usage()
    quit(64)
  let mode = args[0]
  let root = args[1]
  if mode != "check" and mode != "stamp":
    stderr.writeLine("usage error: unknown mode: " & mode)
    quit(64)
  var id = ""
  var dryRun = false
  var ignores = defaultIgnores
  var i = 2
  while i < args.len:
    case args[i]
    of "--id":
      inc i
      if i >= args.len:
        stderr.writeLine("usage error: --id requires a value")
        quit(64)
      id = args[i].strip()
    of "--dry-run":
      dryRun = true
    of "--ignore":
      inc i
      if i >= args.len:
        stderr.writeLine("usage error: --ignore requires a value")
        quit(64)
      parseIgnoreList(args[i], ignores)
    else:
      stderr.writeLine("usage error: unknown option: " & args[i])
      quit(64)
    inc i
  if mode == "stamp" and id.len == 0:
    stderr.writeLine("usage error: stamp mode requires --id <SPDX-ID>")
    quit(64)
  if not dirExists(root):
    stderr.writeLine("error: directory not found: " & root)
    quit(2)
  var files: seq[string] = @[]
  collectFiles(root, ignores, files)
  files.sort()
  var issues = 0
  var changed = 0
  for file in files:
    let prefix = commentPrefix(splitFile(file).ext)
    if prefix.len == 0: continue
    let content = readFile(file)
    let found = detectSpdx(content)
    if mode == "check":
      if found.len == 0:
        echo file & ": missing SPDX header"
        inc issues
      elif id.len > 0 and cmpIgnoreCase(found, id) != 0:
        echo file & ": expected " & id & " but found " & found
        inc issues
    else:
      if found.len == 0:
        if dryRun:
          echo "would stamp: " & file
        else:
          writeFile(file, stampContent(content, prefix, id))
          echo "stamped: " & file
        inc changed
  if mode == "check":
    if issues > 0:
      echo "failed: " & $issues & " file(s) need attention"
      quit(1)
    echo "ok: all supported files carry the expected SPDX header"
  else:
    if dryRun:
      echo "dry-run: " & $changed & " file(s) would be stamped"
    else:
      echo "done: " & $changed & " file(s) stamped"

when isMainModule:
  main()

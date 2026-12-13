import std/[os, strutils]

let repoRoot = parentDir(thisDir())

let envDir =
  if existsEnv("DSP56300_NIM_DIR"):
    getEnv("DSP56300_NIM_DIR")
  else:
    ""
if envDir != "" and dirExists(envDir):
  switch("path", envDir)
elif dirExists(thisDir() / "../../../dsp56300-nim/src"):
  switch("path", thisDir() / "../../../dsp56300-nim/src")
elif dirExists(thisDir() / "../../dsp56300-nim/src"):
  switch("path", thisDir() / "../../dsp56300-nim/src")

switch("path", repoRoot / "src")

# Project-scoped test cache & binary isolation (prevents ~/.cache/nim and tests/ pollution)
let testCacheRoot = getEnv("NIMCACHE", repoRoot / "nimcache") / "tests"
switch("nimcache", testCacheRoot / projectName())
switch("outdir", repoRoot / "nimcache" / "bin")

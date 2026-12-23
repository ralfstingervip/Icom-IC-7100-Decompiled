#!/bin/bash
# Usage: run_ghidra.sh <workdir> <target>   (paths to Ghidra and Java: env.sh)
H="$(cd "$(dirname "$0")" && pwd -W)"; . "$H/env.sh"; W="$1/$2"; { read -r L; read -r B; } < <(tr -d '\r' < "$W/lang.txt")
rm -rf "$W/proj"; mkdir -p "$W/proj"
"$GHIDRA/support/analyzeHeadless.bat" "$(cygpath -w "$W/proj")" p -import "$(cygpath -w "$W/image.bin")" \
  -loader BinaryLoader -loader-baseAddr "$B" -processor "$L" -scriptPath "$(cygpath -w "$H")" \
  -preScript IdaImport.java "$W" -postScript DecompileAll.java "$W" -analysisTimeoutPerFile 900 </dev/null > "$W/run.log" 2>&1
grep -E "ERROR|Exception|Timeout" "$W/run.log" | sort | uniq -c | sort -rn | head -8
grep '^@@' "$W/decomp.txt" | awk '{c[$4]++} END{for(k in c) print "'"$2"'",k,c[k]}'

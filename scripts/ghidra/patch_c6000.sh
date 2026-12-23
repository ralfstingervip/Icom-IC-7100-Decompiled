#!/bin/bash
# Usage: patch_c6000.sh   (paths to Ghidra and Java: env.sh)
# Fix for the C6000 module: a load in a "protected" fetch packet waits 4 cycles also when it is conditional.
# Unpatched, the module lets the next instructions read the old register value there (15 of the 273 IF DSP functions change).
set -e; . "$(dirname "$0")/env.sh"; X="$GHIDRA/Ghidra/Extensions/C6000/lib"; T="$(mktemp -d)"; cd "$T"
"$JAVA_HOME/bin/jar" xf "$(cygpath -w "$X/C6000-src.zip")"; J=$(find . -name C6000ExecutionPackets.java)
grep -q 'contains("\[") ? null : 5;' "$J"; sed -i 's/return insn.getMnemonicString().contains("\[") ? null : 5;/return 5;/' "$J"
CP="$(find "$GHIDRA/Ghidra/Framework" "$GHIDRA/Ghidra/Features/Base" -name '*.jar' | while read -r j; do cygpath -w "$j"; done | tr '\n' ';')$(cygpath -w "$X/C6000.jar")"
printf -- '-cp "%s"\n' "${CP//\\/\\\\}" > args; mkdir out
"$JAVA_HOME/bin/javac" @args -d out "$J"; cp -n "$X/C6000.jar" "$X/C6000.jar.orig"
"$JAVA_HOME/bin/jar" uf "$(cygpath -w "$X/C6000.jar")" -C out .; echo patched

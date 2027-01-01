#!/bin/sh
# البناءُ من الصفر والتدقيق. LEAN يشير إلى Lean 4.34.1
set -e; cd "$(dirname "$0")"; LEAN=${LEAN:-lean}; rm -rf build; mkdir -p build/Nabt build/Nizam; export LEAN_PATH=build
"$LEAN" -DwarningAsError=true -o build/Nabt/PropertyEvidence.olean Nabt/PropertyEvidence.lean
"$LEAN" -DwarningAsError=true -o build/Nizam/ShabakaShaffafa.olean Nizam/ShabakaShaffafa.lean
"$LEAN" -DwarningAsError=true -o build/Nizam/HirasaMajmuat.olean Nizam/HirasaMajmuat.lean
"$LEAN" Audit.lean > AUDIT_OUTPUT.txt
"$LEAN" --run Jadwal.lean > jadwal.txt; "$LEAN" --run JadwalHirasa.lean > jadwal_hirasa.txt
if grep -E "sorryAx|ofReduceBool|trustCompiler" AUDIT_OUTPUT.txt; then echo "مسلّمةٌ ممنوعة"; exit 1; fi
echo "بُني. مبرهنات: $(wc -l < AUDIT_OUTPUT.txt)"; sha256sum jadwal.txt jadwal_hirasa.txt AUDIT_OUTPUT.txt

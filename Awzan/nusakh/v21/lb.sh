#!/bin/bash
# lb.sh FILE [olean] [N]: يبني ملفَّ Lean في awzan21/lean على مكتبتَي A116 وأوزان، بحارسٍ على الذاكرة
cd /home/claude/awzan22/lean
export LEAN_PATH=/tmp/lean-4.34.1-linux/lib/lean:/home/claude/a116b/.lake/build/lib/lean:/home/claude/awzan/lean:/home/claude/awzan21/lean:/home/claude/mashru_b/.lake/build/lib/lean:.
F=$1; O=""; [ -n "$2" ] && [ "$2" != "-" ] && O="-o ${F%.lean}.olean"
S=$(date +%s)
/tmp/lean-4.34.1-linux/bin/lean $O $F > /tmp/lb22_$F.log 2>&1 &
P=$!; HWM=0
while kill -0 $P 2>/dev/null; do
  R=$(grep VmRSS /proc/$P/status 2>/dev/null | awk '{print $2}')
  [ -n "$R" ] && [ "$R" -gt "$HWM" ] && HWM=$R
  if [ -n "$R" ] && [ "$R" -gt 6000000 ]; then kill $P; echo "KILLED at RSS ${R}kB"; fi
  sleep 0.5
done
wait $P; RC=$?
echo "rc=$RC time=$(( $(date +%s) - S ))s peakRSS=$((HWM/1024))MB"
grep -v "depends on axioms\|deprecated" /tmp/lb22_$F.log | head -${3:-30}

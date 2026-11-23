#!/usr/bin/env bash
# Run from the Kites root:  bash examples/custom_vs_standard/run_custom_vs_standard.sh
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
D="$HERE"
echo "== correctness (failed checks, 0 = PASS, ERR = program did not run) =="
printf "%-10s %8s %9s %7s\n" kernel scalar standard custom
for k in vabd vsad vrgb2y vgradmag vconv3; do
  printf "%-10s %8s %9s %7s\n" $k "$(failed $D/${k}_scalar.s)" "$(failed $D/${k}_standard.s)" "$(failed $D/${k}_custom.s)"
done
echo; echo "== kernel instructions retired (total minus data setup) =="
printf "%-10s %8s %9s %7s %13s %13s\n" kernel scalar standard custom "vs standard" "vs scalar"
for k in vabd vsad vrgb2y vgradmag vconv3; do
  i=$(count $D/bench/${k}_init_only.s); s=$(( $(count $D/bench/${k}_scalar_bench.s) - i ))
  t=$(( $(count $D/bench/${k}_standard_bench.s) - i )); c=$(( $(count $D/bench/${k}_custom_bench.s) - i ))
  printf "%-10s %8d %9d %7d %12s%% %12s%%\n" $k $s $t $c "$(pct $c $t)" "$(pct $c $s)"
done

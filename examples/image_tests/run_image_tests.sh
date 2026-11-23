#!/usr/bin/env bash
# Run from the Kites root (the folder that contains build/ and examples/):
#   bash examples/image_tests/run_image_tests.sh
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
D="$HERE"
APPS="app1_motion app2_block_match app3_edges app4_rgb_to_gray app5_smooth"
echo "== correctness: failed checks per program (0 = PASS, ERR = program did not run) =="
printf "%-18s %8s %9s %7s\n" application scalar standard custom
for a in $APPS; do
  printf "%-18s %8s %9s %7s\n" $a "$(failed $D/${a}_scalar.s)" "$(failed $D/${a}_standard.s)" "$(failed $D/${a}_custom.s)"
done
echo; echo "== instructions retired by the image kernel (data setup subtracted) =="
printf "%-18s %8s %9s %7s %13s %12s\n" application scalar standard custom "vs standard" "vs scalar"
for a in $APPS; do
  i=$(count $D/bench/${a}_init_only.s)
  s=$(( $(count $D/bench/${a}_scalar_bench.s) - i )); t=$(( $(count $D/bench/${a}_standard_bench.s) - i )); c=$(( $(count $D/bench/${a}_custom_bench.s) - i ))
  printf "%-18s %8d %9d %7d %12s%% %11s%%\n" $a $s $t $c "$(pct $c $t)" "$(pct $c $s)"
done
echo; echo "(reduction = how many percent fewer instructions the custom version needs)"

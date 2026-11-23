#!/usr/bin/env bash
# Run from the Kites root:  bash examples/image_apps/run_image_apps.sh
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
D="$HERE"
printf "%-16s %-8s %s\n" application version "failed-checks (0 = PASS, ERR = did not run)"
for a in app1_pipeline app2_edge app3_sad_match; do
  for k in vector scalar; do printf "%-16s %-8s %s\n" $a $k "$(failed $D/${a}_$k.s)"; done
done
echo
printf "%-16s %6s %11s %11s %13s %13s %10s\n" application init vec_total sca_total vec_kernel sca_kernel reduction
for a in app1_pipeline app2_edge app3_sad_match; do
  i=$(count $D/bench/${a}_init_only.s); v=$(count $D/bench/${a}_vector_bench.s); s=$(count $D/bench/${a}_scalar_bench.s)
  printf "%-16s %6d %11d %11d %13d %13d %9s%%\n" $a $i $v $s $((v-i)) $((s-i)) "$(pct $((v-i)) $((s-i)))"
done

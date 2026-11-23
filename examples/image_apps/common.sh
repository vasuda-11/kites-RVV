# --- shared helpers (run from the Kites root: the folder that contains build/ and examples/) ---
CLI=${CLI:-./build/kites-cli}
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"      # folder this script lives in
[ -x "$CLI" ] || { echo "ERROR: $CLI not found. Run this from the Kites root after building kites-cli."; exit 1; }
run() {   # run one program; remove old dumps first so stale files can never be read
  [ -f "$1" ] || { echo "ERROR: missing program $1" >&2; return 1; }
  rm -f vm_state/registers_dump.json vm_state/vm_state_dump.json
  "$CLI" "$1" --vm rvss > /dev/null 2>&1 || { echo "ERROR: kites-cli failed on $1" >&2; return 1; }
}
count() { run "$1" || { echo -1; return; }; grep '"instructions_retired"' vm_state/vm_state_dump.json | tr -dc '0-9'; }
failed() { run "$1" || { echo ERR; return; }; grep '"x31"' vm_state/registers_dump.json | sed 's/.*"0x\([0-9a-fA-F]*\)".*/\1/' | sed 's/^0*//; s/^$/0/'; }
pct() { [ "$2" -gt 0 ] 2>/dev/null && echo $(( ($2-$1)*100/$2 )) || echo "n/a"; }

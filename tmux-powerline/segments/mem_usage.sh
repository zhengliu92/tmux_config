# shellcheck shell=bash
# Print memory pressure percentage (macOS compatible)

run_segment() {
	local free_pct used_pct
	free_pct=$(memory_pressure | awk '/System-wide memory free percentage:/ {print $NF+0}')
	used_pct=$(( 100 - free_pct ))
	echo "💾 ${used_pct}%"
	return 0
}

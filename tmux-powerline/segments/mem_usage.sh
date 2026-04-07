# shellcheck shell=bash
# Print memory usage percentage (macOS / Linux)

run_segment() {
	local used_pct
	if [[ "$(uname)" == "Darwin" ]]; then
		local free_pct
		free_pct=$(memory_pressure | awk '/System-wide memory free percentage:/ {print $NF+0}')
		used_pct=$(( 100 - free_pct ))
	else
		used_pct=$(awk '/^MemTotal:/ {total=$2} /^MemAvailable:/ {avail=$2} END {printf "%.0f", (total-avail)*100/total}' /proc/meminfo)
	fi
	echo "💾 ${used_pct}%"
	return 0
}

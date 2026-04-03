# shellcheck shell=bash
# Print CPU usage percentage (macOS compatible)

run_segment() {
	local pct
	pct=$(ps -A -o %cpu | awk '{sum+=$1} END {printf "%.0f", sum / NR}')
	echo $'\uf2db'" ${pct}%"
	return 0
}

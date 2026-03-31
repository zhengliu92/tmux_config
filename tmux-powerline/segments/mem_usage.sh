# shellcheck shell=bash
# Print memory usage percentage

run_segment() {
	free | awk '/Mem:/ {printf "󰍛 %.0f%%", $3/$2*100}'
	return 0
}

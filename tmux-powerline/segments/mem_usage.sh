# shellcheck shell=bash
# Print memory usage percentage (macOS compatible)

run_segment() {
	local page_size pages_free pages_active pages_speculative pages_wired mem_total mem_used pct
	page_size=$(sysctl -n hw.pagesize)
	mem_total=$(sysctl -n hw.memsize)
	read -r pages_free pages_active pages_speculative pages_wired <<< \
		"$(vm_stat | awk '/Pages (free|active|speculative|occupied by compressor)/ {gsub(/\./,"",$NF); printf "%s ", $NF}')"
	mem_used=$(( (pages_active + pages_speculative + pages_wired) * page_size ))
	pct=$(( mem_used * 100 / mem_total ))
	echo "󰍛 ${pct}%"
	return 0
}

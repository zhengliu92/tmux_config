# shellcheck shell=bash
# Print date in Asia/Shanghai timezone

run_segment() {
	TZ=Asia/Shanghai date +"󰃶 %m/%d %a"
	return 0
}

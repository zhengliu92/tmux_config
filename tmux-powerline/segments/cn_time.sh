# shellcheck shell=bash
# Print time in Asia/Shanghai timezone

run_segment() {
	TZ=Asia/Shanghai date +"🕐 %H:%M"
	return 0
}

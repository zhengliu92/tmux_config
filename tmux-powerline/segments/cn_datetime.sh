# shellcheck shell=bash
# Print date and time in Asia/Shanghai timezone

run_segment() {
	TZ=Asia/Shanghai date +"📅 %m/%d %a 🕐 %H:%M"
	return 0
}

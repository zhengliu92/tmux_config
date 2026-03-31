# shellcheck shell=bash
# Print average CPU usage across all cores (from /proc/stat, no delay)

run_segment() {
	# 读取 /proc/stat 第一行 "cpu"（所有核心汇总）
	read -r _ user nice system idle iowait irq softirq _ < /proc/stat
	local total=$((user + nice + system + idle + iowait + irq + softirq))
	local used=$((total - idle - iowait))
	local pct=$((used * 100 / total))
	echo $'\uf2db'" ${pct}%"
	return 0
}

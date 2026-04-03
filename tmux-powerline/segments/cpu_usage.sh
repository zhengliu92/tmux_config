# shellcheck shell=bash
# Print CPU usage percentage (macOS compatible, smoothed)

CACHE_FILE="/tmp/tmux_cpu_cache"
CACHE_TTL=3

run_segment() {
	if [ -f "$CACHE_FILE" ]; then
		local age
		age=$(( $(date +%s) - $(stat -f %m "$CACHE_FILE") ))
		if [ "$age" -lt "$CACHE_TTL" ]; then
			cat "$CACHE_FILE"
			return 0
		fi
	fi

	local pct
	pct=$(top -l 2 -n 0 -s 1 | awk '/CPU usage/ { gsub(/%/,""); print 100 - $7 }' | tail -1)
	pct=$(printf '%.0f' "$pct")

	local result="⚡ ${pct}%"
	echo "$result" > "$CACHE_FILE"
	echo "$result"
	return 0
}

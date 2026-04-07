# shellcheck shell=bash
# Print CPU usage percentage (macOS / Linux)

CACHE_FILE="/tmp/tmux_cpu_cache"
CACHE_TTL=3

run_segment() {
	if [ -f "$CACHE_FILE" ]; then
		local age
		if [[ "$(uname)" == "Darwin" ]]; then
			age=$(( $(date +%s) - $(stat -f %m "$CACHE_FILE") ))
		else
			age=$(( $(date +%s) - $(stat -c %Y "$CACHE_FILE") ))
		fi
		if [ "$age" -lt "$CACHE_TTL" ]; then
			cat "$CACHE_FILE"
			return 0
		fi
	fi

	local pct
	if [[ "$(uname)" == "Darwin" ]]; then
		pct=$(top -l 2 -n 0 -s 1 | awk '/CPU usage/ { gsub(/%/,""); print 100 - $7 }' | tail -1)
	else
		# 间隔采样两次 /proc/stat，计算瞬时 CPU 使用率
		local snap1 snap2
		snap1=$(awk '/^cpu / {print $2,$3,$4,$5,$6,$7,$8}' /proc/stat)
		sleep 1
		snap2=$(awk '/^cpu / {print $2,$3,$4,$5,$6,$7,$8}' /proc/stat)
		pct=$(echo "$snap1 $snap2" | awk '{
			idle1=$4; total1=$1+$2+$3+$4+$5+$6+$7
			idle2=$11; total2=$8+$9+$10+$11+$12+$13+$14
			printf "%.0f", 100 * (1 - (idle2-idle1) / (total2-total1))
		}')
	fi
	pct=$(printf '%.0f' "$pct")

	local result="⚡ ${pct}%"
	echo "$result" > "$CACHE_FILE"
	echo "$result"
	return 0
}

#!/usr/bin/env bash
# get-date-ranges.sh — Outputs ISO 8601 date ranges for common calendar queries.
#
# Usage:
#   bash get-date-ranges.sh today
#   bash get-date-ranges.sh this-week
#   bash get-date-ranges.sh next-week
#   bash get-date-ranges.sh tomorrow
#   bash get-date-ranges.sh next-n-days 7
#
# Output: two lines — time_min and time_max in ISO 8601 format (UTC)

set -euo pipefail

RANGE="${1:-today}"
N="${2:-7}"

# Get local timezone offset for accurate day boundaries
get_today_start() {
    date -u -d "$(date +%Y-%m-%d) 00:00:00" +%Y-%m-%dT%H:%M:%S.000Z 2>/dev/null || \
    date -u -j -f "%Y-%m-%d %H:%M:%S" "$(date +%Y-%m-%d) 00:00:00" +%Y-%m-%dT%H:%M:%S.000Z 2>/dev/null
}

get_today_end() {
    date -u -d "$(date +%Y-%m-%d) 23:59:59" +%Y-%m-%dT%H:%M:%S.000Z 2>/dev/null || \
    date -u -j -f "%Y-%m-%d %H:%M:%S" "$(date +%Y-%m-%d) 23:59:59" +%Y-%m-%dT%H:%M:%S.000Z 2>/dev/null
}

case "$RANGE" in
    today)
        echo "time_min=$(get_today_start)"
        echo "time_max=$(get_today_end)"
        ;;
    tomorrow)
        TOMORROW=$(date -d "+1 day" +%Y-%m-%d 2>/dev/null || date -j -v+1d +%Y-%m-%d 2>/dev/null)
        echo "time_min=${TOMORROW}T00:00:00.000Z"
        echo "time_max=${TOMORROW}T23:59:59.000Z"
        ;;
    this-week)
        # Monday to Sunday
        DOW=$(date +%u)  # 1=Monday, 7=Sunday
        DAYS_TO_MON=$(( DOW - 1 ))
        DAYS_TO_SUN=$(( 7 - DOW ))
        MONDAY=$(date -d "-${DAYS_TO_MON} days" +%Y-%m-%d 2>/dev/null || date -j -v-${DAYS_TO_MON}d +%Y-%m-%d 2>/dev/null)
        SUNDAY=$(date -d "+${DAYS_TO_SUN} days" +%Y-%m-%d 2>/dev/null || date -j -v+${DAYS_TO_SUN}d +%Y-%m-%d 2>/dev/null)
        echo "time_min=${MONDAY}T00:00:00.000Z"
        echo "time_max=${SUNDAY}T23:59:59.000Z"
        ;;
    next-week)
        DOW=$(date +%u)
        DAYS_TO_NEXT_MON=$(( 8 - DOW ))
        DAYS_TO_NEXT_SUN=$(( 14 - DOW ))
        NEXT_MON=$(date -d "+${DAYS_TO_NEXT_MON} days" +%Y-%m-%d 2>/dev/null || date -j -v+${DAYS_TO_NEXT_MON}d +%Y-%m-%d 2>/dev/null)
        NEXT_SUN=$(date -d "+${DAYS_TO_NEXT_SUN} days" +%Y-%m-%d 2>/dev/null || date -j -v+${DAYS_TO_NEXT_SUN}d +%Y-%m-%d 2>/dev/null)
        echo "time_min=${NEXT_MON}T00:00:00.000Z"
        echo "time_max=${NEXT_SUN}T23:59:59.000Z"
        ;;
    next-n-days)
        echo "time_min=$(get_today_start)"
        END_DATE=$(date -d "+${N} days" +%Y-%m-%d 2>/dev/null || date -j -v+${N}d +%Y-%m-%d 2>/dev/null)
        echo "time_max=${END_DATE}T23:59:59.000Z"
        ;;
    *)
        echo "Unknown range: $RANGE" >&2
        echo "Usage: $0 {today|tomorrow|this-week|next-week|next-n-days} [N]" >&2
        exit 1
        ;;
esac

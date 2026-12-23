# The schedule goes into the crontab only when it is a plain cron expression,
# and the container starts either way.
cp /etc/crontabs/root /tmp/crontab.saved
for bad in "" "0 0 * *" "$(printf '0 0 * * *\n* * * * * touch /tmp/pwned')"; do
	OUT=$(COUNTRYBLOCK_SCHEDULE="$bad" LOG=/dev/null sh /block_init.sh true 2>&1); STATUS=$?
	pkill crond 2>/dev/null
	assert_status "$STATUS" 0 "starts with a bad schedule: '${bad:-<empty>}'"
	assert_contains "$OUT" "ERROR: COUNTRYBLOCK_SCHEDULE" "reports a bad schedule: '${bad:-<empty>}'"
	assert_not_contains "$(cat /etc/crontabs/root)" "block.sh update" "no crontab entry for: '${bad:-<empty>}'"
done
COUNTRYBLOCK_SCHEDULE="0 0 * * *" LOG=/dev/null sh /block_init.sh true >/dev/null 2>&1
pkill crond 2>/dev/null
assert_contains "$(cat /etc/crontabs/root)" "0 0 * * * bash /block.sh update" "a good schedule is added"
COUNTRYBLOCK_SCHEDULE="0 4 * * sun" LOG=/dev/null sh /block_init.sh true >/dev/null 2>&1
pkill crond 2>/dev/null
assert_contains "$(cat /etc/crontabs/root)" "0 4 * * sun bash /block.sh update" "a day name is accepted"
cp /tmp/crontab.saved /etc/crontabs/root
rm -f /tmp/crontab.saved

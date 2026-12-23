#! /bin/sh

LOG=/var/log/block.log

sed -i "/bash \\/block\\.sh update/d" /etc/crontabs/root
printf "Removing any existing crontab entries for block.sh\n" >> $LOG
case "$COUNTRYBLOCK_SCHEDULE" in
  *[!0-9A-Za-z*,/\ ---]*|"")
    ERR="has unexpected characters or is empty" ;;
  *)
    if [ "$(printf '%s' "$COUNTRYBLOCK_SCHEDULE" | wc -w)" -ne 5 ]; then
      ERR="needs exactly 5 fields"
    else
      ERR=""
    fi ;;
esac
if [ -z "$ERR" ]; then
  echo "$COUNTRYBLOCK_SCHEDULE bash /block.sh update" >> /etc/crontabs/root
  printf "Adding block.sh crontab entry (%b)\n" "$COUNTRYBLOCK_SCHEDULE" >> $LOG
else
  printf "ERROR: COUNTRYBLOCK_SCHEDULE %s (%s); the ranges load at start but are not refreshed\n" "$ERR" "$COUNTRYBLOCK_SCHEDULE" | tee -a $LOG >&2
fi
crond -d 8
printf "Starting the cron daemon\n" >> $LOG

# Execute the entrypoint
exec "$@"

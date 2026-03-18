BOOT=$(journalctl --no-pager -o short-iso-precise \
    -u systemd-logind \
    | grep -v "^--" \
    | head -1 \
    | awk '{ split($1, dt, "T"); split(dt[2], hr, "-"); printf "%s %s", dt[1], hr[1] }')

SHUTDOWN=$(journalctl --no-pager -o short-iso-precise \
    -u systemd-logind \
    | grep -E "System is powering off|System is rebooting" \
    | tail -1 \
    | awk '{ split($1, dt, "T"); split(dt[2], hr, "-"); printf "%s %s", dt[1], hr[1] }')

if [[ -z "$SHUTDOWN" ]]; then
    echo "Sistema ainda está ativo — nenhum desligamento registrado."
    echo "Boot registrado em: $BOOT"
    exit 0
fi

BOOT_TS=$(date -d "$BOOT" +%s)
SHUTDOWN_TS=$(date -d "$SHUTDOWN" +%s)
DIFF=$(( SHUTDOWN_TS - BOOT_TS ))

DAYS=$(( DIFF / 86400 ))
HOURS=$(( (DIFF % 86400) / 3600 ))
MINUTES=$(( (DIFF % 3600) / 60 ))
SECONDS=$(( DIFF % 60 ))

echo "Último boot       : $BOOT"
echo "Último desligamento: $SHUTDOWN"
echo "Tempo de atividade : ${DAYS}d ${HOURS}h ${MINUTES}m ${SECONDS}s"
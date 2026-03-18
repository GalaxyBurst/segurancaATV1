LOG="/var/log/dpkg.log"

DATES=$(for i in $(seq 0 6); do date -d "$i days ago" "+%Y-%m-%d"; done | tr '\n' '|' | sed 's/|$//')

grep -E "^($DATES)" "$LOG" \
    | grep " install " \
    | awk '{
        date    = $1
        hour    = $2
        package = $4

        sub(/:.*/, "", package)

        printf "Data: %-12s | Hora: %-10s | Pacote: %s\n", date, hour, package
    }'
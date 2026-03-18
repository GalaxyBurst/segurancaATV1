LOG="/var/log/dpkg.log"

grep " remove " "$LOG" \
    | awk '{
        date    = $1
        hour    = $2
        package = $4

        sub(/:.*/, "", package)

        printf "Data: %-12s | Hora: %-10s | Pacote: %s\n", date, hour, package
    }'
LOG="/var/log/dpkg.log"

grep " upgrade " "$LOG" \
    | awk '{
        date    = $1
        hour    = $2
        package = $4

        sub(/:.*/, "", package)

        old_version = $5
        new_version = $6

        printf "Data: %-12s | Hora: %-10s | Pacote: %-30s | De: %-20s | Para: %s\n", date, hour, package, old_version, new_version
    }'
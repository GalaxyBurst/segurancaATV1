LOG="/var/log/auth.log"

grep "sudo:.*COMMAND" "$LOG" \
    | awk '{
        datetime = $1

        user = $4

        for (i=1; i<=NF; i++) {
            if ($i ~ /^COMMAND=/) command = substr($i, 9)
        }

        printf "Data/Hora: %-40s | Usuário: %-15s | Comando: %s\n", datetime, user, command
    }'
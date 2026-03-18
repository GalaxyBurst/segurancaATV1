LOG="/var/log/auth.log"

grep "sudo.*COMMAND" "$LOG" \
    | grep -E "apt|apt-get|dpkg" \
    | awk '{
        split($1, dt, "T")
        split(dt[2], hr, "-")

        user = $4
        sub(/:/, "", user)

        match($0, /COMMAND=.*/)
        command = substr($0, RSTART + 8)

        if (command ~ /install/)                action = "INSTALAR "
        else if (command ~ /remove|purge/)      action = "REMOVER  "
        else if (command ~ /upgrade|dist-upgrade|full-upgrade/) action = "ATUALIZAR"
        else if (command ~ /autoremove/)        action = "AUTO-REMOVER"
        else if (command ~ /update/)            action = "ATUALIZAR LISTA"
        else                                    action = "OUTRO    "

        printf "Data: %-12s | Hora: %-10s | Usuário: %-15s | Ação: %-16s | Comando: %s\n", dt[1], hr[1], user, action, command
    }'
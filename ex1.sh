LOG="/var/log/auth.log"

grep "gdm-password" "$LOG" \
    | grep "authentication failure" \
    | grep -oP '(?<=user=)\S+' \
    | sort \
    | uniq -c \
    | sort -rn \
    | awk '{printf "Usuário: %-20s | Tentativas: %d\n", $2, $1}'
LOG="/var/log/syslog"

awk '{
    service = $3
    sub(/\[.*\]/, "", service)
    sub(/:/, "", service)

    count[service]++
}
END {
    for (service in count)
        printf "%d %s\n", count[service], service
}' "$LOG" \
| sort -rn \
| awk '{
    printf "Mensagens: %-10s | Serviço: %s\n", $1, $2
}'
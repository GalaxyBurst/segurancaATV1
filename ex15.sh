LOG="/var/log/auth.log"

if [[ -z "$1" ]]; then
    echo "Uso: $0 YYYY-MM-DD"
    echo "Exemplo: $0 2026-03-12"
    exit 1
fi

DATA="$1"

grep "^$DATA" "$LOG" \
    | awk -F'T' '{
        split($2, hr, ":")
        hora = hr[1]

        if (hora >= 14 && hora < 15) print $0
    }'
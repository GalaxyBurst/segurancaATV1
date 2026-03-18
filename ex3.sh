LOG="/var/log/auth.log"

grep "su:session.*session opened" "$LOG" \
    | awk '{
        for (i=1; i<=NF; i++) {
            if ($i == "user") target = $(i+1)
            if ($i == "by")   origin = $(i+1)
        }

        sub(/\(.*\)/, "", origin)

        printf "De: %-15s | Para: %s\n", origin, target
    }'
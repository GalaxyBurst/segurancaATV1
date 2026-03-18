LOG="/var/log/syslog"

grep -iE "critical|fatal|segfault" "$LOG" \
    | awk '{
        split($1, dt, "T")
        split(dt[2], hr, "-")

        if ($0 ~ /[Ss]egfault/)        severity = "SEGFAULT"
        else if ($0 ~ /[Ff]atal/)      severity = "FATAL   "
        else if ($0 ~ /[Cc]ritical/)   severity = "CRÍTICO "

        $1 = ""; $2 = ""
        msg = substr($0, 3)

        printf "Data: %-12s | Hora: %-10s | Tipo: %-10s | %s\n", dt[1], hr[1], severity, msg
    }'
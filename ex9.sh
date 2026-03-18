LOG="/var/log/syslog"

grep -E "Started|Stopped|Failed|Starting|Stopping" "$LOG" \
    | grep "systemd" \
    | awk '{
        split($1, dt, "T")
        split(dt[2], hr, "-")

        if ($0 ~ /Started/)       status = "INICIADO "
        else if ($0 ~ /Stopped/)  status = "PARADO   "
        else if ($0 ~ /Failed/)   status = "FALHOU   "
        else if ($0 ~ /Starting/) status = "INICIANDO"
        else if ($0 ~ /Stopping/) status = "PARANDO  "

        match($0, /Started|Stopped|Failed|Starting|Stopping/)
        service = substr($0, RSTART + RLENGTH + 1)

        printf "Data: %-12s | Hora: %-10s | Status: %-12s | Serviço: %s\n", dt[1], hr[1], status, service
    }'
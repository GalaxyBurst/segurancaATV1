LOG="/var/log/syslog"

grep -iE "segfault|killed process|out of memory|oom.killer|cannot allocate" "$LOG" \
    | awk '{
        split($1, dt, "T")
        split(dt[2], hr, "-")

        if ($0 ~ /[Ss]egfault/)                          type = "SEGFAULT  "
        else if ($0 ~ /[Oo]ut of [Mm]emory|oom.killer/)  type = "OOM KILLER"
        else if ($0 ~ /[Kk]illed [Pp]rocess/)            type = "KILLED    "
        else if ($0 ~ /[Cc]annot [Aa]llocate/)           type = "SEM MEMÓRIA"

        process = ""
        for (i=1; i<=NF; i++) {
            if ($i == "process") { process = $(i+1); break }
            if ($i ~ /segfault/) { process = $(i-2); break }
        }

        sub(/\[.*\]/, "", process)
        sub(/:/, "", process)

        $1 = ""; $2 = ""
        msg = substr($0, 3)

        printf "Data: %-12s | Hora: %-10s | Tipo: %-12s | Processo: %-15s | %s\n", dt[1], hr[1], type, process, msg
    }'
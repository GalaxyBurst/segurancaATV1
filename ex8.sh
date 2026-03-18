journalctl --no-pager -o short-iso-precise \
    -k \
    | grep -iE "error|fail|warn|critical|panic|oops|bug|fault" \
    | awk '{
        split($1, dt, "T")
        split(dt[2], hr, "-")

        if ($0 ~ /[Pp]anic|[Oo]ops|[Bb]ug/)        severity = "CRÍTICO"
        else if ($0 ~ /[Ee]rror|[Ff]ail|[Ff]ault/)  severity = "ERRO   "
        else if ($0 ~ /[Ww]arn/)                     severity = "AVISO  "
        else                                          severity = "INFO   "

        $1 = ""; $2 = ""
        msg = substr($0, 3)

        printf "Data: %-12s | Hora: %-10s | Severity: %-10s | %s\n", dt[1], hr[1], severity, msg
    }'
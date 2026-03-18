LOG="/var/log/apt/term.log"

grep -iE "error|warning|fail|couldn't|unable|problem" "$LOG" \
    | awk '{
        if ($0 ~ /[Ee]rror|[Ff]ail|[Cc]ouldn.t|[Uu]nable|[Pp]roblem/) severity = "ERRO   "
        else if ($0 ~ /[Ww]arning/)                                     severity = "AVISO  "

        printf "Tipo: %-10s | Mensagem: %s\n", severity, $0
    }'
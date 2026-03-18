journalctl --no-pager -o short-iso-precise \
    -u systemd-logind \
    | grep -E "System is powering off|System is rebooting" \
    | awk '{
        split($1, dt, "T")
        split(dt[2], hr, "-")

        if ($0 ~ /Reboot|rebooting/) tipo = "Reinicialização"
        else                         tipo = "Desligamento"

        printf "Data: %-12s | Hora: %-10s | Tipo: %s\n", dt[1], hr[1], tipo
    }'
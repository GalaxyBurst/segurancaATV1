journalctl -b 0 --no-pager -o short-iso-precise \
    | grep -v "^--" \
    | head -1 \
    | awk '{
        split($1, dt, "T")
        split(dt[2], hr, "-")
        printf "Último boot: %s às %s\n", dt[1], hr[1]
    }'
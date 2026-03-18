last "$USER" --time-format iso \
    | grep -v "seat0\|login screen\|wtmp\|^$" \
    | awk '{
        login  = $4
        status = $5

        if (status == "still") {
            printf "Login: %-35s | Logout: %-20s | Duração: ainda ativo\n", login, "ativo"
            next
        }

        logout = $6

        cmd = "date -d \"" login "\" +%s 2>/dev/null"
        cmd | getline login_ts
        close(cmd)

        cmd = "date -d \"" logout "\" +%s 2>/dev/null"
        cmd | getline logout_ts
        close(cmd)

        if (login_ts == "" || logout_ts == "") next

        diff = logout_ts - login_ts

        hours   = int(diff / 3600)
        minutes = int((diff % 3600) / 60)
        seconds = int(diff % 60)

        printf "Login: %-35s | Logout: %-35s | Duração: %02dh %02dm %02ds\n", \
            login, logout, hours, minutes, seconds
    }'
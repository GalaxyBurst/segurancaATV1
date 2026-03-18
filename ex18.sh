LOG="/var/log/auth.log"

grep -iE "Failed|failure|Invalid user|authentication error" "$LOG" \
    | awk '{
        split($1, dt, "T")
        split(dt[2], hr, "-")

        service = $3
        sub(/\[.*\]/, "", service)
        sub(/:/, "", service)

        if (service ~ /sshd/)                  method = "SSH    "
        else if (service ~ /su/)               method = "SU     "
        else if (service ~ /sudo/)             method = "SUDO   "
        else if (service ~ /login/)            method = "LOGIN  "
        else if (service ~ /gdm|lightdm|sddm/) method = "DESKTOP"
        else                                   method = "OUTRO  "

        user = ""
        for (i=1; i<=NF; i++) {
            if ($i == "user"  || \
                $i == "for"   || \
                $i == "USER=" || \
                $i == "invalid") {
                user = $(i+1)
                sub(/\(.*\)/, "", user)
                break
            }
        }

        if (user == "") user = "desconhecido"

        printf "Data: %-12s | Hora: %-10s | Método: %-10s | Usuário: %s\n", dt[1], hr[1], method, user
    }'
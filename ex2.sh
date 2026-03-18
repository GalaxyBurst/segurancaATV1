LOG="/var/log/auth.log"

grep -E "Accepted password|Accepted publickey|pam_unix.*session opened.*for user" "$LOG" \
    | awk '{
        datetime = $1

        if ($0 ~ /Accepted password/)       { user = $7  }
        else if ($0 ~ /Accepted publickey/) { user = $7  }
        else if ($0 ~ /session opened/)     { user = $9  }

        printf "Data/Hora: %-40s | Usuário: %s\n", datetime, user
    }'
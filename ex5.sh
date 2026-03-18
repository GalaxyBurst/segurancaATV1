LOG="/var/log/auth.log"

grep -E "Invalid user|user unknown|not allowed|not in sudoers|not permitted|illegal user|User not known" "$LOG" \
    | awk '{
        datetime = $1

        if ($0 ~ /Invalid user|illegal user/)  reason = "Usuário inexistente"
        else if ($0 ~ /user unknown/)          reason = "Usuário desconhecido"
        else if ($0 ~ /not in sudoers/)        reason = "Não está no sudoers"
        else if ($0 ~ /not allowed/)           reason = "Acesso não permitido"
        else if ($0 ~ /not permitted/)         reason = "Operação não permitida"
        else if ($0 ~ /User not known/)        reason = "Usuário não reconhecido"

        for (i=1; i<=NF; i++) {
            if ($i == "user" || $i == "for") user = $(i+1)
        }

        printf "Data/Hora: %-40s | Usuário: %-20s | Motivo: %s\n", datetime, user, reason
    }'
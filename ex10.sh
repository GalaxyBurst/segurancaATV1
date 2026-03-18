LOG="/var/log/syslog"

grep -iE "usb|disk|sda|sdb|nvme|pci|memory|ram|cpu|gpu|thermal|battery|ata|scsi|mmc|bluetooth|firmware" "$LOG" \
    | grep -iE "error|fail|warn|critical|fault|disconnect|reset|timeout|corrupt|bad|lost|offline" \
    | awk '{
        split($1, dt, "T")
        split(dt[2], hr, "-")

        if ($0 ~ /[Ee]rror|[Ff]ail|[Ff]ault|[Cc]orrupt|[Bb]ad/)      severity = "ERRO   "
        else if ($0 ~ /[Ww]arn|[Tt]imeout|[Rr]eset|[Ll]ost/)         severity = "AVISO  "
        else if ($0 ~ /[Dd]isconnect|[Oo]ffline/)                     severity = "CRÍTICO"

        if ($0 ~ /[Uu][Ss][Bb]/)                                      device = "USB      "
        else if ($0 ~ /[Nn][Vv][Mm][Ee]/)                             device = "NVMe     "
        else if ($0 ~ /sd[a-z]|[Aa][Tt][Aa]|[Ss][Cc][Ss][Ii]/)       device = "DISCO    "
        else if ($0 ~ /[Mm]emory|[Rr][Aa][Mm]/)                       device = "MEMÓRIA  "
        else if ($0 ~ /[Cc][Pp][Uu]|[Tt]hermal/)                      device = "CPU/TEMP "
        else if ($0 ~ /[Gg][Pp][Uu]/)                                  device = "GPU      "
        else if ($0 ~ /[Pp][Cc][Ii]/)                                  device = "PCI      "
        else if ($0 ~ /[Bb]luetooth/)                                  device = "BLUETOOTH"
        else if ($0 ~ /[Bb]attery/)                                    device = "BATERIA  "
        else                                                            device = "OUTRO    "

        $1 = ""; $2 = ""
        msg = substr($0, 3)

        printf "Data: %-12s | Hora: %-10s | Severity: %-10s | Device: %-12s | %s\n", dt[1], hr[1], severity, device, msg
    }'
#!/bin/sh
interface="$1"
status="$2"

case "$status" in

up)
    case "$interface" in
        eno1)
            case "$IP4_DOMAINS" in *"iiserpune.ac.in"*)
                systemctl --no-block restart iiserlogin.service
                exit
                ;;
            esac
            ;;
        wlp5s0)
            case "$CONNECTION_ID" in "Students"|"Guest")
                systemctl --no-block restart iiserlogin.service
                exit
                ;;
            esac
            ;;
    esac
    nmcli -t device show | grep -qFm1 "iiserpune.ac.in" ||
        systemctl --no-block stop iiserlogin.service
    ;;

down)
    nmcli -t device show | grep -qFm1 "iiserpune.ac.in" ||
        systemctl --no-block stop iiserlogin.service
    ;;

esac

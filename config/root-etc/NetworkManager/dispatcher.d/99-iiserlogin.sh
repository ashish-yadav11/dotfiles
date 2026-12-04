#!/bin/sh
[ -S /tmp/.X11-unix/X0 ] || exit 0
case "$2" in
    up|dhcp4-change|connectivity-change|down)
        if nmcli -g IP4.DOMAIN device show | grep -qF "iiserpune.ac.in" ; then
            systemctl --machine=ashish@.host --user --no-block start iiserlogin.service
        else
            systemctl --machine=ashish@.host --user --no-block stop iiserlogin.service 2>/dev/null
        fi
        ;;
esac

#!/bin/sh
case "$2" in
    up|dhcp4-change|connectivity-change|down)
        # X11 check to not launch the login script at boot before Xorg
        if [ -S /tmp/.X11-unix/X0 ] && nmcli -g IP4.DOMAIN device show | grep -qF "iiserpune.ac.in"; then
            systemctl --machine=ashish@.host --user --no-block start iiserlogin.service
        else
            systemctl --machine=ashish@.host --user --no-block stop iiserlogin.service 2>/dev/null
        fi
        ;;
esac

#!/data/data/com.termux/files/usr/bin/bash
# WiFi Alias — Termux tool (root lage)
# "hazi" network-e tomar phone "Free" nam-e dekhabe.
# Ashol SSID bodlay na — shudhu device name bodlay (router admin panel-e
# tomar phone "Free" nam-e dekhabe) ar Termux-e info dekhabe alias diye.
#
# Bebohar:
#   bash wifi-alias.sh on      -> Free nam-e cholbe
#   bash wifi-alias.sh off     -> ager nam-e firbe
#   bash wifi-alias.sh status  -> ekhon ki obostha dekhabe

ALIAS="Free"
REAL="hazi"
SAVE="$HOME/.wifi-alias-orig"

need_root() {
  if ! su -c 'id -u' 2>/dev/null | grep -qx 0; then
    echo "Root lagbe! su kaj korche na — root thakle abar try koro."
    exit 1
  fi
}

show() {
  echo "--- Wi-Fi info (alias lagano) ---"
  if command -v termux-wifi-connectioninfo >/dev/null 2>&1; then
    termux-wifi-connectioninfo 2>/dev/null | sed "s/$REAL/$ALIAS/g"
  else
    echo "(termux-api nei, tai shudhu IP dekhacchi)"
    ip -brief addr show wlan0 2>/dev/null
  fi
  echo "Device name ekhon: $(settings get global device_name 2>/dev/null)"
}

case "$1" in
  on)
    need_root
    cur="$(settings get global device_name 2>/dev/null)"
    if [ -n "$cur" ] && [ "$cur" != "$ALIAS" ]; then
      echo "$cur" > "$SAVE"
    fi
    su -c "settings put global device_name \"$ALIAS\""
    echo "Device name bodle dilam: $ALIAS"
    echo "Wi-Fi restart hocche..."
    su -c 'svc wifi disable'
    sleep 2
    su -c 'svc wifi enable'
    sleep 5
    show
    echo ""
    echo "Router admin panel-e ekhon tomar phone 'Free' nam-e dekhabe."
    ;;
  off)
    need_root
    if [ -f "$SAVE" ]; then
      orig="$(cat "$SAVE")"
      su -c "settings put global device_name \"$orig\""
      rm -f "$SAVE"
      echo "Device name firiye dilam: $orig"
    else
      su -c 'settings delete global device_name'
      echo "Device name default-e firiye dilam."
    fi
    su -c 'svc wifi disable'
    sleep 2
    su -c 'svc wifi enable'
    sleep 5
    show
    ;;
  status|*)
    show
    echo ""
    echo "Bebohar: bash wifi-alias.sh on   (Free nam-e cholbe)"
    echo "         bash wifi-alias.sh off  (ager nam-e firbe)"
    ;;
esac

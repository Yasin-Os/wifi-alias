#!/data/data/com.termux/files/usr/bin/bash
# WiFi Alias installer — Termux
# https://github.com/Yasin-Os/wifi-alias
set -e
REPO="https://raw.githubusercontent.com/Yasin-Os/wifi-alias/main"
echo "WiFi Alias install hocche..."
curl -sLo "$PREFIX/bin/wifi-alias" "$REPO/wifi-alias.sh"
chmod +x "$PREFIX/bin/wifi-alias"
echo ""
echo "Done! Bebohar:"
echo "  wifi-alias on      (Free nam-e cholbe)"
echo "  wifi-alias off     (ager nam-e firbe)"
echo "  wifi-alias status  (ekhon ki obostha)"

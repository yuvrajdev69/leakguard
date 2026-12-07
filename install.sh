#!/usr/bin/env bash
# LeakGuard installer.   Install: sudo ./install.sh     Remove: sudo ./install.sh --uninstall
# Installs to /usr/sbin because the default sudo secure_path on Kali/Debian contains /usr/sbin.

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="/usr/sbin/leakguard"

if [[ $EUID -ne 0 ]]; then echo "Run as root: sudo ./install.sh"; exit 1; fi

case "${1:-}" in
  --uninstall)
    if [[ -f /var/lib/leakguard/state.env ]]; then
      echo "LeakGuard is still ON. Turn your VPN off, run 'sudo leakguard off', then uninstall."
      exit 1
    fi
    rm -f "$DEST" /etc/leakguard.conf
    echo "LeakGuard removed."
    ;;
  "")
    if [[ ! -f $DIR/leakguard ]]; then echo "File 'leakguard' not found next to install.sh"; exit 1; fi
    if [[ -f /var/lib/anon/state.env ]]; then
      echo "The old 'anon' script is still ON. Run 'sudo anon off' first."
      exit 1
    fi
    install -m 755 "$DIR/leakguard" "$DEST" || exit 1
    echo "Installed: $DEST"
    echo "Try:  sudo leakguard        (menu)"
    echo "      sudo leakguard info   (what is hidden and what is not)"
    ;;
  *)
    echo "Usage: sudo ./install.sh [--uninstall]"; exit 1 ;;
esac

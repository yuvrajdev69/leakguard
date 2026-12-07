# Changelog

## 0.1.0 - first public version
- Menu and CLI: `on`, `off`, `status`, `info`, `check`, `firefox`
- Kill switch (iptables) that allows only the VPN server, DHCP, localhost and tun
- IPv6 disable (sysctl + NetworkManager), optional MAC and hostname randomize
- Optional timezone to UTC while ON
- Browser module (experimental): WebRTC policy for Brave and Chrome/Chromium, hardened Firefox profile, hints for Tor Browser
- Backup and restore of firewall, IPv6, hostname, MAC, timezone; automatic rollback if `on` fails
- English and Hinglish (Hindi in English letters) texts

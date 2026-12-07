# LeakGuard

VPN leak protection for Kali Linux and Debian. One command turns on a kill switch, turns off IPv6, fixes WebRTC leaks in your browser, and can randomize your MAC address and hostname. One command turns it all off again.

> **LeakGuard reduces leaks. It does not make you fully anonymous.**
> Use it only on systems and networks you own or are allowed to test.

## Why

When you use a VPN on Linux, your real address can still leak:

- **IPv6** often goes around the VPN tunnel and shows your ISP address.
- **DNS** requests can go to your router or ISP.
- **If the VPN drops**, traffic silently continues over your normal connection.
- **WebRTC** in the browser can reveal your real IP.

LeakGuard closes these holes and then checks that they are really closed.

## What it hides and what it does not

|                           | Status                                                                                            |
| ------------------------- | ------------------------------------------------------------------------------------------------- |
| Real IPv4 (ISP address)   | Hidden (sites see the VPN server IP)                                                              |
| Real IPv6                 | Hidden (IPv6 is switched off)                                                                     |
| DNS leaks to ISP / router | Hidden (firewall blocks them)                                                                     |
| Leaks when the VPN drops  | Hidden (kill switch)                                                                              |
| MAC address and hostname  | Hidden from the local WiFi / router only. Websites never see them                                 |
| WebRTC IP leak            | Hidden in Brave, Chrome, Chromium (policy) and the Firefox profile. Tor Browser already blocks it |
| Timezone mismatch         | Fixed (set to UTC while ON)                                                                       |
| Browser fingerprint       | **Partly.** Reduced, not removed (see below)                                                      |
| Your VPN provider         | **Not hidden.** It sees your real IP and connection time                                          |
| Logins, cookies, accounts | **Not hidden.** They identify you                                                                 |
| Your own mistakes         | **Not hidden**                                                                                    |

## Requirements

- Kali Linux or Debian-based system with NetworkManager
- Root (sudo)
- `iptables`, `ip6tables`, `iproute2`, `curl` (run `sudo leakguard check` to see what is missing)
- An OpenVPN VPN. The kill switch is built for the `tun` interface.

## Install

```bash
git clone https://github.com/yuvrajdev69/leakguard.git
cd leakguard
sudo ./install.sh
```

Remove it with `sudo ./install.sh --uninstall` (run `sudo leakguard off` first if it is ON).

## Quick start

LeakGuard does **not** start your VPN. You do that yourself (Network settings or `openvpn`).

```text
1. sudo leakguard on        answer the questions, check the summary, confirm
2. turn your VPN ON         (Network settings, or: sudo openvpn --config file.ovpn)
3. sudo leakguard status    every line should be [OK]
4. use your browser
5. close the browser, turn the VPN OFF
6. sudo leakguard off
```

Run `sudo leakguard` with no command to open the menu. Use `--lang hi` for Hinglish (Hindi in English letters).

### Commands

| Command                  | What it does                                           |
| ------------------------ | ------------------------------------------------------ |
| `sudo leakguard`         | Open the menu                                          |
| `sudo leakguard on`      | Start protection                                       |
| `sudo leakguard off`     | Put everything back to normal                          |
| `sudo leakguard status`  | Leak check: tunnel, IPv4, IPv6, DNS, firewall, browser |
| `leakguard info`         | What is hidden and what is not                         |
| `sudo leakguard check`   | Check that the needed tools are installed              |
| `sudo leakguard firefox` | Start the hardened Firefox profile                     |

## What `on` asks and changes

| Question              | Default | What it does                                                                                                  |
| --------------------- | ------- | ------------------------------------------------------------------------------------------------------------- |
| Randomize MAC address | no      | Random MAC for your WiFi card. WiFi reconnects. Can fail on routers with MAC filtering                        |
| Randomize hostname    | yes     | Random name like `pc-a3f9c1`. Hides that you use Kali from the router                                         |
| Disable IPv6          | yes     | sysctl and NetworkManager, so it stays off after reconnect                                                    |
| Kill switch           | yes     | Blocks everything except the VPN server, DHCP, localhost and `tun`. Your LAN (router, printer) is blocked too |
| Timezone to UTC       | yes     | Removes the "IP in one country, clock in another" mismatch                                                    |
| Browser               | other   | See the browser module below                                                                                  |

Before changing anything, LeakGuard saves your firewall rules, IPv6 settings, hostname, MAC and timezone in `/var/lib/leakguard`. `off` restores them. If `on` fails or you press Ctrl+C, it rolls back by itself.

## Browser module (experimental in 0.1.0)

| Browser           | WebRTC                                                                                | Fingerprint                                                                                        |
| ----------------- | ------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- |
| Tor Browser       | Already blocked. Nothing to do                                                        | Already reduced. Do not maximize the window, add no extensions, do not log in to personal accounts |
| Brave             | Fixed by a policy file (`/etc/brave/policies/managed/`)                               | Manual: Shields, set "Block fingerprinting" to Strict                                              |
| Chrome / Chromium | Fixed by a policy file (`/etc/opt/chrome/...`, `/etc/chromium/...`)                   | **Cannot be hidden.** Use Tor Browser or the Firefox profile                                       |
| Firefox           | Off in a separate profile (`sudo leakguard firefox`). Video calls will not work there | `privacy.resistFingerprinting` is on in that profile                                               |

Policy files are removed by `off`. Restart the browser fully after `on`, then open `brave://policy` or `chrome://policy` to check. Test pages: <https://browserleaks.com/webrtc> and <https://coveryourtracks.eff.org>.

## Limits

- The kill switch only knows OpenVPN on the `tun` interface. WireGuard apps (for example the Proton VPN or Mullvad apps) use other interfaces. With those, answer **no** to the kill switch question and use the kill switch of the VPN app itself.
- Captive-portal WiFi (hotel, college) will not log in while the kill switch is ON. Log in first, then run `on`.
- After a reboot the firewall is gone but the saved state stays. Run `sudo leakguard off`, then `on` again.
- Tested by the author on Kali Linux with WiFi and an OpenVPN connection made in Network settings. Other setups are not tested yet.

## Troubleshooting

- **Internet stuck:** `sudo leakguard off` always restores everything. If it says nothing is ON but the firewall is blocking, it offers to reset it.
- **`sudo: leakguard: command not found`:** the installer puts the file in `/usr/sbin`. Check `sudo sh -c 'echo $PATH'`.
- **VPN connects but sites do not open:** DNS. `status` prints the fix.
- **VPN will not connect after `on`:** check the server, port and protocol shown in the summary against your `.ovpn` file.

## Contributing

Issues and pull requests are welcome, especially: WireGuard support, more distros, and test reports from different setups. Please run `shellcheck leakguard` before sending changes.

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).

## Author

Yuvraj Singh - [github.com/yuvrajdev69](https://github.com/yuvrajdev69)

## Author

Yuvraj Singh - [github.com/yuvrajdev69](https://github.com/yuvrajdev69)

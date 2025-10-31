# 🚀 Xray REALITY Installer

<div align="center">

![Xray Logo](https://img.shields.io/badge/Xray-REALITY-blue?style=for-the-badge&logo=v2ray)
![Debian](https://img.shields.io/badge/Debian-12-red?style=for-the-badge&logo=debian)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Production_Ready-brightgreen?style=for-the-badge)

**One-Click Xray REALITY Setup for Debian 12 with Maximum Obfuscation**

[Features](#-features) • [Quick Start](#-quick-start) • [Installation](#%EF%B8%8F-installation) • [Clients](#-supported-clients) • [FAQ](#-faq)

</div>

---

## 📖 Table of Contents

- [What is This?](#-what-is-this)
- [Features](#-features)
- [Why REALITY Protocol?](#-why-reality-protocol)
- [Quick Start](#-quick-start)
- [Installation](#%EF%B8%8F-installation)
- [Supported Clients](#-supported-clients)
- [Configuration](#%EF%B8%8F-configuration)
- [Troubleshooting](#-troubleshooting)
- [FAQ](#-faq)
- [Security](#-security)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🌟 What is This?

A **fully automated** Xray REALITY installer that sets up a **censorship-resistant proxy** on your Debian 12 VPS in under 2 minutes. Your traffic becomes **completely indistinguishable** from normal HTTPS connections to legitimate websites like Microsoft or Cloudflare.

### Perfect For:
- 🌍 Bypassing internet censorship
- 🔒 Privacy-focused browsing
- 🛡️ Protecting your online identity
- 🚫 Circumventing geographical restrictions

---

## ✨ Features

<table>
<tr>
<td>

### 🎯 Core Features
- ✅ **One-command installation**
- ✅ **REALITY protocol** (best obfuscation)
- ✅ **No domain required**
- ✅ **No SSL certificates needed**
- ✅ **Automatic firewall setup**
- ✅ **QR code generation**
- ✅ **Latest Xray version**

</td>
<td>

### 🛡️ Security
- ✅ **DPI-resistant** traffic
- ✅ **Active probing protection**
- ✅ **Zero fingerprinting**
- ✅ **TLS 1.3 mimicry**
- ✅ **Random credentials**
- ✅ **Automatic updates**

</td>
</tr>
</table>

---

## 🎭 Why REALITY Protocol?

REALITY is the **most advanced** proxy obfuscation technology available:

```mermaid
graph LR
    A[Your Device] -->|Encrypted Traffic| B[REALITY Server]
    B -->|Looks like HTTPS to Microsoft| C[Censor/Firewall]
    C -->|Cannot Detect!| D[Internet]

    style A fill:#4CAF50
    style B fill:#2196F3
    style C fill:#FF9800
    style D fill:#9C27B0
```

### 🆚 Comparison

| Feature | REALITY | Shadowsocks | VMess | OpenVPN |
|---------|---------|-------------|-------|---------|
| **Obfuscation** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐ |
| **Speed** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐ |
| **Detection Resistance** | ⭐⭐⭐⭐⭐ | ⭐⭐ | ⭐⭐⭐ | ⭐ |
| **Setup Complexity** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐ |
| **No Certificate Required** | ✅ | ✅ | ✅ | ❌ |

---

## 🚀 Quick Start

```bash
# 1. Download the installer
wget https://raw.githubusercontent.com/simplehostingserverd/xray/main/ready.sh

# 2. Run it (that's it!)
sudo bash ready.sh
```

**⏱️ Installation Time:** ~2 minutes

**📱 Result:** QR code + Connection URI ready to use!

---

## 🛠️ Installation

### Prerequisites

- ✅ Debian 12 (Bookworm) VPS
- ✅ Root access
- ✅ Port 443 available
- ✅ Basic terminal knowledge

### Step-by-Step

<details>
<summary><b>📹 Click to expand detailed instructions</b></summary>

#### 1️⃣ Connect to Your VPS

```bash
ssh root@your-vps-ip
```

#### 2️⃣ Fix DNS (if needed)

```bash
sudo bash -c 'echo "nameserver 1.1.1.1" > /etc/resolv.conf'
```

#### 3️⃣ Download and Run

```bash
# Download
wget https://raw.githubusercontent.com/simplehostingserverd/xray/main/ready.sh

# Make executable
chmod +x ready.sh

# Run as root
sudo bash ready.sh
```

#### 4️⃣ Scan the QR Code!

The script will display:
- ✅ QR code to scan
- ✅ VLESS URI to copy
- ✅ All connection details
- ✅ Server status

</details>

### 🎬 What Happens During Installation?

```
🔍 Checking network...           ✓
🧹 Cleaning repositories...      ✓
📦 Installing packages...        ✓
🔥 Configuring firewall...       ✓
⬇️  Downloading Xray...          ✓
🔑 Generating keys...            ✓
⚙️  Creating config...           ✓
🚀 Starting service...           ✓
📱 Generating QR code...         ✓
```

---

## 📱 Supported Clients

### Android
- **v2rayNG** (Recommended) - [Download](https://github.com/2dust/v2rayNG/releases)
- **NekoBox** - [Download](https://github.com/MatsuriDayo/NekoBoxForAndroid/releases)

### iOS
- **Shadowrocket** - [App Store](https://apps.apple.com/app/shadowrocket/id932747118)
- **Stash** - [App Store](https://apps.apple.com/app/stash/id1596063349)

### Windows
- **v2rayN** (Recommended) - [Download](https://github.com/2dust/v2rayN/releases)
- **NekoRay** - [Download](https://github.com/MatsuriDayo/nekoray/releases)

### macOS
- **V2rayU** - [Download](https://github.com/yanue/V2rayU/releases)
- **FoXray** - [Download](https://github.com/FoXZilla/Marzban-examples)

### Linux
- **v2rayA** - [Download](https://github.com/v2rayA/v2rayA/releases)
- **Qv2ray** - [Download](https://github.com/Qv2ray/Qv2ray/releases)

---

## ⚙️ Configuration

### Connection Details Location

All your connection info is saved here:
```bash
cat /etc/xray/connection-details.txt
```

### Manual Configuration

If you need to configure manually:

```yaml
Protocol: VLESS
Security: reality
Transport: tcp
Flow: xtls-rprx-vision
Port: 443
```

### Custom Settings

<details>
<summary><b>🎛️ Advanced Options</b></summary>

#### Change Target Site

```bash
REALITY_TARGET=www.cloudflare.com sudo bash ready.sh
```

#### Use Custom Domain (Optional)

```bash
DOMAIN=yourdomain.com sudo bash ready.sh
```

</details>

---

## 🔧 Troubleshooting

### Common Issues

<details>
<summary><b>❌ Connection Failed</b></summary>

**Check if Xray is running:**
```bash
systemctl status xray
```

**View logs:**
```bash
journalctl -u xray -f
```

**Restart service:**
```bash
systemctl restart xray
```

</details>

<details>
<summary><b>🔥 Firewall Blocking</b></summary>

**Check firewall status:**
```bash
ufw status
```

**Allow port 443:**
```bash
ufw allow 443/tcp
```

</details>

<details>
<summary><b>🔑 Lost Connection Details?</b></summary>

**View saved configuration:**
```bash
cat /etc/xray/connection-details.txt
```

**Regenerate QR code:**
```bash
cat /etc/xray/connection-details.txt | grep "vless://" | qrencode -t ansiutf8
```

</details>

<details>
<summary><b>📡 Slow Speeds</b></summary>

1. Try a different target site:
```bash
REALITY_TARGET=www.cloudflare.com sudo bash ready.sh
```

2. Check server load:
```bash
htop
```

3. Test network speed:
```bash
curl -s https://raw.githubusercontent.com/sivel/speedtest-cli/master/speedtest.py | python3 -
```

</details>

---

## ❓ FAQ

<details>
<summary><b>Q: Is this legal?</b></summary>

**A:** Using Xray/V2Ray is legal in most countries for personal privacy. However, check your local laws. This tool is designed for legitimate privacy protection, not illegal activities.

</details>

<details>
<summary><b>Q: Do I need a domain name?</b></summary>

**A:** No! REALITY works without a domain or SSL certificate. Just a VPS IP address is enough.

</details>

<details>
<summary><b>Q: Can I use one server for multiple devices?</b></summary>

**A:** Yes! The same connection details work on unlimited devices simultaneously.

</details>

<details>
<summary><b>Q: How do I update Xray?</b></summary>

**A:** Simply re-run the script:
```bash
sudo bash ready.sh
```

</details>

<details>
<summary><b>Q: What's the difference between this and Shadowsocks?</b></summary>

**A:** REALITY is significantly harder to detect and block. It mimics real HTTPS traffic to legitimate sites, making it nearly impossible to distinguish from normal browsing.

</details>

<details>
<summary><b>Q: How much does it cost?</b></summary>

**A:** The script is free. You only pay for your VPS hosting (~$5/month from providers like DigitalOcean, Vultr, or Linode).

</details>

---

## 🛡️ Security

### Best Practices

- 🔒 **Keep your UUID secret** - It's your authentication
- 🔄 **Update regularly** - Run the script monthly for latest Xray
- 🔥 **Enable firewall** - Script does this automatically
- 📊 **Monitor logs** - Check `journalctl -u xray` occasionally
- 🚫 **Don't share configs** - Each user should have their own

### What Makes REALITY Secure?

```
┌─────────────────────────────────────────┐
│  Your Traffic                           │
│  ↓                                      │
│  Encrypted with TLS 1.3                 │
│  ↓                                      │
│  Looks exactly like HTTPS to Microsoft  │
│  ↓                                      │
│  Cannot be detected by DPI              │
│  ↓                                      │
│  Cannot be blocked without blocking     │
│  legitimate sites                       │
└─────────────────────────────────────────┘
```

---

## 🎯 Use Cases

### ✅ Recommended For:

- 🌐 Accessing blocked websites
- 📰 Reading censored news
- 💬 Using banned messaging apps
- 🎓 Academic research
- 🔒 Privacy protection
- 🌍 Traveling in restrictive countries

### ❌ Not Recommended For:

- 🏴‍☠️ Illegal activities
- 📥 High-bandwidth torrenting (use seedbox)
- 🎮 Gaming (adds latency)
- 💼 Corporate networks (check policy)

---

## 📊 Server Management

### Useful Commands

```bash
# View live logs
journalctl -u xray -f

# Check service status
systemctl status xray

# Restart Xray
systemctl restart xray

# View connection details
cat /etc/xray/connection-details.txt

# Check Xray version
xray version

# Test configuration
xray test -c /etc/xray/config.json

# View active connections
ss -tulpn | grep 443
```

---

## 🔄 Updating

### Update Xray

```bash
# Re-run the installer
sudo bash ready.sh
```

The script will:
- ✅ Backup old configuration
- ✅ Install latest Xray
- ✅ Keep your credentials
- ✅ Restart service

---

## 💡 Pro Tips

<details>
<summary><b>🚀 Performance Optimization</b></summary>

Add to `/etc/sysctl.conf`:
```bash
net.core.rmem_max = 67108864
net.core.wmem_max = 67108864
net.ipv4.tcp_rmem = 4096 87380 67108864
net.ipv4.tcp_wmem = 4096 65536 67108864
net.core.default_qdisc = fq
net.ipv4.tcp_congestion_control = bbr
```

Apply:
```bash
sudo sysctl -p
```

</details>

<details>
<summary><b>🔒 Extra Security</b></summary>

**Disable password authentication (use SSH keys only):**
```bash
sudo sed -i 's/#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
sudo systemctl restart sshd
```

**Install fail2ban:**
```bash
sudo apt-get install -y fail2ban
sudo systemctl enable fail2ban
```

</details>

---

## 🤝 Contributing

Contributions are welcome! Here's how:

1. 🍴 Fork the repository
2. 🌿 Create a feature branch (`git checkout -b feature/amazing`)
3. 💾 Commit your changes (`git commit -m 'Add amazing feature'`)
4. 📤 Push to the branch (`git push origin feature/amazing`)
5. 🎉 Open a Pull Request

### Development

```bash
# Clone the repo
git clone https://github.com/simplehostingserverd/xray.git
cd xray

# Make changes
nano ready.sh

# Test on Debian 12
bash ready.sh
```

---

## 📝 Changelog

### v1.0.0 (2024-10-31)
- ✨ Initial release
- ✅ REALITY protocol support
- ✅ Automatic installation
- ✅ QR code generation
- ✅ Xray 25.10.15+ support

---

## 🙏 Credits

- **Xray-core** - [XTLS/Xray-core](https://github.com/XTLS/Xray-core)
- **REALITY Protocol** - [RPRX](https://github.com/RPRX)
- **V2Ray Project** - [v2ray](https://www.v2ray.com/)

---

## 📄 License

This project is licensed under the **MIT License** - see below for details:

```
MIT License

Copyright (c) 2024 Simple Hosting Server

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 📞 Support

- 🐛 **Bug Reports:** [GitHub Issues](https://github.com/simplehostingserverd/xray/issues)
- 💬 **Discussions:** [GitHub Discussions](https://github.com/simplehostingserverd/xray/discussions)
- 📧 **Email:** Open an issue for support

---

## ⚠️ Disclaimer

This tool is provided for **educational and privacy purposes only**. Users are responsible for complying with their local laws and regulations. The authors are not responsible for any misuse or damage caused by this software.

**Use responsibly and ethically.**

---

## 🌟 Star History

If this project helped you, please consider giving it a ⭐!

[![Star History Chart](https://api.star-history.com/svg?repos=simplehostingserverd/xray&type=Date)](https://star-history.com/#simplehostingserverd/xray&Date)

---

<div align="center">

### Made with ❤️ for internet freedom

**[⬆ Back to Top](#-xray-reality-installer)**

[![GitHub](https://img.shields.io/badge/GitHub-simplehostingserverd-181717?style=for-the-badge&logo=github)](https://github.com/simplehostingserverd/xray)

</div>

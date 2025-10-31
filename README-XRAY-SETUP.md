# Xray V2Ray Setup Scripts - Fixed & Enhanced

## Critical Issues Found in Original Script

### 1. **FATAL BUG: XTLS Flow Incompatibility** ❌
```json
// WRONG - Will cause connection failures
"streamSettings": {
  "network": "ws",
  "flow": "xtls-rprx-vision"  // XTLS flows don't work with WebSocket!
}
```

**Problem**: The original script used `"flow": "xtls-rprx-vision"` with WebSocket transport. XTLS flows are **only compatible with TCP transport**, not WebSocket. This causes immediate connection failures.

**Fix**: Remove the flow parameter entirely when using WebSocket, or use TCP with REALITY/XTLS.

### 2. **Incorrect Client Configuration**
The original generated a VMess-style client JSON instead of proper VLESS parameters.

### 3. **Missing Security Features**
- No firewall configuration
- No certbot auto-renewal setup
- No validation of certificate acquisition
- Running everything as root without sandboxing

### 4. **Poor Obfuscation**
WebSocket + TLS is good but not the best available. REALITY protocol is far superior.

---

## Available Scripts

### 1. `xray-setup-fixed.sh` - Standard WebSocket + TLS
**Use when**: You have a domain and want reliable, well-supported setup

**Features**:
- ✅ WebSocket + TLS (fixed, working version)
- ✅ Nginx reverse proxy with realistic camouflage site
- ✅ Let's Encrypt automatic certificates
- ✅ Firewall (UFW) configuration
- ✅ Proper client configuration files
- ✅ QR codes for easy import

**Obfuscation Level**: Good (7/10)
- Traffic looks like HTTPS
- Requires domain and certificates
- Can be detected by sophisticated DPI

**Usage**:
```bash
sudo DOMAIN=yourdomain.com EMAIL=you@email.com bash xray-setup-fixed.sh
```

---

### 2. `xray-setup-reality.sh` - REALITY Protocol (BEST OBFUSCATION)
**Use when**: You want maximum obfuscation and stealth

**Features**:
- ✅ **REALITY protocol** - mimics TLS to real websites (www.microsoft.com, etc.)
- ✅ No domain or certificate needed
- ✅ Traffic indistinguishable from normal HTTPS
- ✅ Resistant to active probing and DPI
- ✅ Fallback WebSocket mode included
- ✅ Advanced firewall rules

**Obfuscation Level**: Excellent (10/10)
- Traffic appears as legitimate connections to major sites
- Cannot be detected without blocking the target site
- No certificate fingerprinting possible
- Passes deep packet inspection

**Usage**:
```bash
# Basic REALITY setup (no domain needed)
sudo bash xray-setup-reality.sh

# With custom target site
sudo REALITY_TARGET=www.cloudflare.com bash xray-setup-reality.sh

# With WebSocket fallback and domain
sudo DOMAIN=yourdomain.com REALITY_TARGET=www.microsoft.com bash xray-setup-reality.sh
```

---

## Obfuscation Comparison

| Method | Obfuscation | Setup Complexity | Compatibility | Detection Risk |
|--------|-------------|------------------|---------------|----------------|
| **Original Script** | ❌ Broken | Medium | None (doesn't work) | High (broken config) |
| **WebSocket + TLS** | ⭐⭐⭐ | Medium | Excellent | Medium |
| **REALITY** | ⭐⭐⭐⭐⭐ | Low | Good (newer clients) | Very Low |

---

## How REALITY Works (Best Obfuscation)

REALITY is the most advanced obfuscation technique available:

1. **Perfect TLS Mimicry**: Your traffic looks exactly like HTTPS connections to real websites (Microsoft, Cloudflare, etc.)

2. **No Certificates Needed**: Doesn't require domain ownership or SSL certificates

3. **Active Probing Resistant**:
   - If censors probe your server, they see real TLS handshakes
   - The server forwards unrecognized connections to the real target site
   - Impossible to distinguish from a legitimate proxy/CDN

4. **SNI-Based Routing**:
   - Uses Server Name Indication (SNI) to identify legitimate clients
   - Wrong SNI? Connection goes to real website
   - Correct SNI + auth? Connection goes to Xray

5. **No Traffic Patterns**:
   - Uses real TLS certificates from the target site
   - Traffic timing matches legitimate connections
   - Cannot be fingerprinted

**Example**: With `REALITY_TARGET=www.microsoft.com`:
- Censors scanning your port 443 see normal Microsoft HTTPS traffic
- Your authenticated clients connect successfully
- Unauthenticated probes are forwarded to real Microsoft servers
- Zero distinguishable difference from a CDN node

---

## Quick Start Guide

### For Maximum Stealth (Recommended)
```bash
# Download the REALITY script
wget https://your-repo/xray-setup-reality.sh

# Run with default settings (mimics www.microsoft.com)
sudo bash xray-setup-reality.sh

# Or with custom target
sudo REALITY_TARGET=www.cloudflare.com bash xray-setup-reality.sh
```

### For Standard Setup (if you have a domain)
```bash
# Download fixed WebSocket script
wget https://your-repo/xray-setup-fixed.sh

# Run with your domain
sudo DOMAIN=example.com EMAIL=you@email.com bash xray-setup-fixed.sh
```

---

## Client Configuration

### For REALITY Setup

**Best Clients (REALITY Support)**:
- **Android**: v2rayNG (v1.8.0+), NekoBox
- **Windows**: v2rayN (v6.0+), NekoRay
- **macOS**: V2rayU, FoXray
- **iOS**: Limited support (Shadowrocket partial)
- **Linux**: Qv2ray with Xray core, v2rayA

**Connection Method**:
1. Scan the QR code generated by the script
2. Or copy the REALITY URI: `vless://[uuid]@[host]:443?...`
3. Ensure client flow is set to: `xtls-rprx-vision`

### For WebSocket Setup

**Compatible Clients**: All V2Ray/Xray clients

**Connection Method**:
1. Scan QR code or import VLESS URI
2. Or manually configure with details from `/etc/xray/client-config.json`

---

## Testing Your Setup

After installation:

```bash
# Check services
systemctl status xray
systemctl status nginx  # (if using WebSocket)

# View logs
journalctl -u xray -f

# Test from client
curl --proxy socks5://127.0.0.1:10808 ifconfig.me
```

---

## Troubleshooting

### REALITY Connection Fails
```bash
# Check Xray is running
systemctl status xray

# Verify target site is accessible
curl -I https://www.microsoft.com

# Check firewall
ufw status
ufw allow 443/tcp

# View detailed logs
journalctl -u xray -n 100
```

### WebSocket Connection Fails
```bash
# Check nginx
systemctl status nginx
nginx -t

# Verify certificate
certbot certificates

# Test nginx proxy
curl -I https://yourdomain.com

# Check Xray internal port
ss -tlnp | grep 16823
```

---

## Security Best Practices

1. **Keep UUID Secret**: This is your authentication - don't share it
2. **Update Regularly**: `bash xray-setup-reality.sh` to reinstall with latest version
3. **Monitor Logs**: Check for suspicious connection attempts
4. **Use Strong Passwords**: If you added password authentication
5. **Firewall**: Only allow necessary ports (22, 80, 443)

---

## Performance Tuning

Add to `/etc/sysctl.conf` for better performance:

```bash
# Increase buffer sizes
net.core.rmem_max = 67108864
net.core.wmem_max = 67108864
net.ipv4.tcp_rmem = 4096 87380 67108864
net.ipv4.tcp_wmem = 4096 65536 67108864

# Enable BBR congestion control
net.core.default_qdisc = fq
net.ipv4.tcp_congestion_control = bbr

# Apply
sudo sysctl -p
```

---

## Why Choose REALITY?

| Scenario | Recommended Setup |
|----------|------------------|
| High censorship environment | **REALITY** ⭐ |
| Need maximum stealth | **REALITY** ⭐ |
| Don't have a domain | **REALITY** ⭐ |
| Maximum compatibility needed | WebSocket + TLS |
| You have a domain already | Either (REALITY still better) |
| iOS clients only | WebSocket + TLS |

---

## Technical Details

### REALITY Key Generation
```bash
# Generate new keys
xray x25519

# Output:
# Private key: kJwbI2VXMwpS...
# Public key: fT8zy4jE9...

# Private key stays on server
# Public key goes in client config
```

### WebSocket Path Security
Random paths prevent:
- Path enumeration attacks
- Automated scanning
- Traffic pattern analysis

Format: `/[16 random alphanumeric chars]`

---

## Migration Guide

### From Original (Broken) Script
```bash
# Stop old service
systemctl stop xray

# Backup old config
cp /etc/xray/config.json /etc/xray/config.json.backup

# Run new script
sudo bash xray-setup-reality.sh

# Update clients with new QR codes
```

### From WebSocket to REALITY
```bash
# Keep both running on different ports
# REALITY: 443 (primary)
# WebSocket: 8443 (fallback)

sudo ENABLE_WS_FALLBACK=true bash xray-setup-reality.sh
```

---

## FAQ

**Q: Which script should I use?**
A: `xray-setup-reality.sh` for best obfuscation. Use `xray-setup-fixed.sh` only if your clients don't support REALITY.

**Q: Do I need a domain for REALITY?**
A: No! That's the beauty of REALITY - no domain or certificate needed.

**Q: Can REALITY be detected?**
A: Extremely difficult. Traffic is indistinguishable from HTTPS to legitimate sites.

**Q: What if my client doesn't support REALITY?**
A: Run `xray-setup-reality.sh` with `ENABLE_WS_FALLBACK=true` and `DOMAIN=yourdom.com` to get both methods.

**Q: How do I update Xray?**
A: Re-run the script. It will detect existing installation and update configs.

**Q: Is this legal?**
A: Using Xray/V2Ray is legal in most countries. Check your local laws. These tools are designed for privacy, not illegal activity.

---

## Credits & Resources

- **Xray-core**: https://github.com/XTLS/Xray-core
- **REALITY Protocol**: https://github.com/XTLS/REALITY
- **V2Ray Documentation**: https://www.v2ray.com/

---

## Support

If you encounter issues:

1. Check logs: `journalctl -u xray -n 50`
2. Validate config: `xray test -c /etc/xray/config.json`
3. Review this README
4. Check Xray GitHub issues

---

**Last Updated**: 2024-10-30
**Tested On**: Debian 12 (Bookworm)
**Xray Version**: 1.8.23+

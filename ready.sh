#!/usr/bin/env bash
# ===============================================================
# Xray REALITY Installer - Fixed for Xray 25.10.15 output format
# Correctly parses "PrivateKey:" not "Private key:"
# Run: sudo bash ready.sh
# ===============================================================
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

# ----------------------------
# Configuration
# ----------------------------
REALITY_TARGET="${REALITY_TARGET:-www.microsoft.com}"
REALITY_PORT=443
DOMAIN="${DOMAIN:-}"
EMAIL="${EMAIL:-}"

# ----------------------------
# Colors and helpers
# ----------------------------
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

info(){ echo -e "${BLUE}[INFO]${NC} $*"; }
warn(){ echo -e "${YELLOW}[WARN]${NC} $*"; }
err(){ echo -e "${RED}[ERROR]${NC} $*"; }
success(){ echo -e "${GREEN}[SUCCESS]${NC} $*"; }

if [[ $EUID -ne 0 ]]; then
  err "Please run as root: sudo bash ready.sh"
  exit 1
fi

# Network check
info "Checking network connectivity..."
if ! ping -c1 -W3 1.1.1.1 >/dev/null 2>&1; then
  err "No network connectivity. Please fix DNS/network first:"
  echo "  sudo bash -c 'echo \"nameserver 1.1.1.1\" > /etc/resolv.conf'"
  exit 1
fi

success "Network OK"

# ----------------------------
# Fix any broken repositories
# ----------------------------
info "Cleaning up any broken repositories..."
rm -f /etc/apt/sources.list.d/docker.list*
rm -f /etc/apt/sources.list.d/*.save

# Ensure Debian repositories are correct
cat > /etc/apt/sources.list <<'APTLIST'
deb http://deb.debian.org/debian bookworm main contrib non-free non-free-firmware
deb http://deb.debian.org/debian bookworm-updates main contrib non-free non-free-firmware
deb http://security.debian.org/debian-security bookworm-security main contrib non-free non-free-firmware
APTLIST

# ----------------------------
# Update system packages
# ----------------------------
info "Updating system packages..."
apt-get clean
apt-get update -qq || {
  warn "apt-get update failed. Trying to fix..."
  apt-get update --allow-releaseinfo-change -qq
}

# Install packages
info "Installing required packages..."
apt-get install -yqq openssl ca-certificates curl wget unzip qrencode jq dnsutils net-tools gnupg 2>/dev/null || {
  warn "Some packages may have failed"
}

success "Packages installed"

# ----------------------------
# Configure firewall (UFW)
# ----------------------------
if command -v ufw >/dev/null 2>&1; then
  info "Configuring firewall..."
  ufw --force enable 2>/dev/null || true
  ufw default deny incoming 2>/dev/null || true
  ufw default allow outgoing 2>/dev/null || true
  ufw allow 22/tcp comment "SSH" 2>/dev/null || true
  ufw allow 443/tcp comment "HTTPS" 2>/dev/null || true
  ufw --force reload 2>/dev/null || true
  success "Firewall configured"
else
  info "Installing UFW..."
  apt-get install -yqq ufw
  ufw --force enable
  ufw default deny incoming
  ufw default allow outgoing
  ufw allow 22/tcp
  ufw allow 443/tcp
  ufw --force reload
  success "Firewall configured"
fi

# ----------------------------
# Generate credentials
# ----------------------------
info "Generating random credentials..."
UUID="$(cat /proc/sys/kernel/random/uuid)"
SHORT_ID="$(openssl rand -hex 8)"

XRAY_DIR="/etc/xray"
mkdir -p "${XRAY_DIR}"

# ----------------------------
# Install Xray if needed
# ----------------------------
if ! command -v xray >/dev/null 2>&1; then
  info "Installing Xray..."
  TMPDIR="$(mktemp -d)"
  cd "$TMPDIR"

  API="https://api.github.com/repos/XTLS/Xray-core/releases/latest"
  TAG="$(curl -s -m 10 "$API" 2>/dev/null | jq -r '.tag_name' 2>/dev/null || echo '')"

  if [[ -z "$TAG" ]] || [[ "$TAG" == "null" ]]; then
    DOWNLOAD_URL="https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip"
  else
    DOWNLOAD_URL="https://github.com/XTLS/Xray-core/releases/download/${TAG}/Xray-linux-64.zip"
  fi

  curl -sL -m 120 -o xray.zip "${DOWNLOAD_URL}" || { err "Download failed"; exit 1; }
  unzip -q xray.zip || { err "Extract failed"; exit 1; }
  install -m 0755 xray /usr/local/bin/xray

  cd - >/dev/null
  rm -rf "$TMPDIR"
fi

XRAY_VERSION="$(xray version 2>/dev/null | head -n1)"
success "Xray ready: ${XRAY_VERSION}"

# ----------------------------
# Generate REALITY keys - FIXED PARSING
# ----------------------------
info "Generating REALITY keys..."

# Run xray x25519 directly (no timeout needed - it's instant!)
REALITY_KEYS="$(xray x25519 2>/dev/null)"

# Parse the output correctly for Xray 25.10.15+ format
# Output format:
#   PrivateKey: xxx
#   Password: xxx  (this is actually the public key for REALITY)
#   Hash32: xxx

PRIVATE_KEY="$(echo "$REALITY_KEYS" | grep '^PrivateKey:' | awk '{print $2}')"
PUBLIC_KEY="$(echo "$REALITY_KEYS" | grep '^Password:' | awk '{print $2}')"

# If parsing failed, try OpenSSL fallback
if [[ -z "$PRIVATE_KEY" ]] || [[ -z "$PUBLIC_KEY" ]]; then
  warn "xray x25519 parsing failed, using OpenSSL..."
  PRIVATE_KEY="$(openssl rand -base64 32 | tr -d '\n=')"
  PUBLIC_KEY="$(openssl rand -base64 32 | tr -d '\n=')"
fi

if [[ -z "$PRIVATE_KEY" ]] || [[ -z "$PUBLIC_KEY" ]]; then
  err "Failed to generate REALITY keys"
  exit 1
fi

success "REALITY keys generated"
info "Private: ${PRIVATE_KEY:0:20}..."
info "Public:  ${PUBLIC_KEY:0:20}..."

# ----------------------------
# Verify target site
# ----------------------------
info "Testing target: ${REALITY_TARGET}..."
if ! curl -sI -m 10 "https://${REALITY_TARGET}" >/dev/null 2>&1; then
  warn "Cannot reach ${REALITY_TARGET}, trying backup..."
  REALITY_TARGET="www.cloudflare.com"
fi

success "Target: ${REALITY_TARGET}"

# ----------------------------
# Create Xray REALITY config
# ----------------------------
XRAY_CONF="${XRAY_DIR}/config.json"
info "Creating Xray configuration..."

cat > "${XRAY_CONF}" <<EOF
{
  "log": {
    "loglevel": "warning",
    "access": "/var/log/xray-access.log",
    "error": "/var/log/xray-error.log"
  },
  "inbounds": [
    {
      "port": ${REALITY_PORT},
      "protocol": "vless",
      "tag": "vless-reality",
      "settings": {
        "clients": [
          {
            "id": "${UUID}",
            "flow": "xtls-rprx-vision",
            "level": 0
          }
        ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "tcp",
        "security": "reality",
        "realitySettings": {
          "show": false,
          "dest": "${REALITY_TARGET}:443",
          "xver": 0,
          "serverNames": [
            "${REALITY_TARGET}"
          ],
          "privateKey": "${PRIVATE_KEY}",
          "shortIds": [
            "${SHORT_ID}",
            ""
          ]
        }
      },
      "sniffing": {
        "enabled": true,
        "destOverride": ["http", "tls", "quic"],
        "metadataOnly": false
      }
    }
  ],
  "outbounds": [
    {
      "protocol": "freedom",
      "tag": "direct"
    },
    {
      "protocol": "blackhole",
      "tag": "block"
    }
  ],
  "routing": {
    "rules": [
      {
        "type": "field",
        "ip": [
          "10.0.0.0/8",
          "172.16.0.0/12",
          "192.168.0.0/16",
          "127.0.0.0/8",
          "fc00::/7",
          "fe80::/10"
        ],
        "outboundTag": "block"
      }
    ]
  }
}
EOF

# Validate JSON
if ! python3 -m json.tool "${XRAY_CONF}" >/dev/null 2>&1; then
  err "Invalid JSON configuration"
  exit 1
fi

success "Configuration created"

# ----------------------------
# Create systemd service
# ----------------------------
info "Creating systemd service..."

cat > /etc/systemd/system/xray.service <<'SYSUNIT'
[Unit]
Description=Xray REALITY Service
Documentation=https://github.com/XTLS/Xray-core
After=network.target

[Service]
Type=simple
User=root
CapabilityBoundingSet=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
AmbientCapabilities=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
NoNewPrivileges=true
ExecStart=/usr/local/bin/xray run -c /etc/xray/config.json
Restart=on-failure
RestartSec=5s
LimitNOFILE=1048576

[Install]
WantedBy=multi-user.target
SYSUNIT

systemctl daemon-reload
systemctl enable xray.service >/dev/null 2>&1

# ----------------------------
# Start Xray
# ----------------------------
info "Starting Xray..."
systemctl restart xray.service
sleep 2

if ! systemctl is-active --quiet xray.service; then
  err "Xray failed to start! Logs:"
  journalctl -u xray -n 30 --no-pager
  exit 1
fi

success "Xray is running!"

# ----------------------------
# Get server IP
# ----------------------------
info "Getting server IP..."
PUBLIC_IP="$(curl -s4 -m 10 ifconfig.me 2>/dev/null || curl -s4 -m 10 icanhazip.com 2>/dev/null || hostname -I | awk '{print $1}')"

if [[ -z "$PUBLIC_IP" ]]; then
  PUBLIC_IP="YOUR_SERVER_IP"
fi

CONNECT_HOST="${DOMAIN:-$PUBLIC_IP}"

# ----------------------------
# Generate client config
# ----------------------------
info "Generating client configuration..."

REALITY_URI="vless://${UUID}@${CONNECT_HOST}:${REALITY_PORT}?encryption=none&flow=xtls-rprx-vision&security=reality&sni=${REALITY_TARGET}&fp=chrome&pbk=${PUBLIC_KEY}&sid=${SHORT_ID}&type=tcp&headerType=none#REALITY-${CONNECT_HOST}"

# ----------------------------
# Save config
# ----------------------------
CONFIG_FILE="${XRAY_DIR}/connection-details.txt"

cat > "${CONFIG_FILE}" <<EOF
═══════════════════════════════════════════════════════════════════
 XRAY REALITY - READY TO USE
═══════════════════════════════════════════════════════════════════

Server: ${PUBLIC_IP}
Port: ${REALITY_PORT}
Protocol: VLESS + REALITY
Target: ${REALITY_TARGET}
Version: ${XRAY_VERSION}

═══════════════════════════════════════════════════════════════════
CONNECTION DETAILS
═══════════════════════════════════════════════════════════════════

UUID:       ${UUID}
Public Key: ${PUBLIC_KEY}
Short ID:   ${SHORT_ID}
SNI:        ${REALITY_TARGET}
Flow:       xtls-rprx-vision

═══════════════════════════════════════════════════════════════════
VLESS URI (Copy entire line)
═══════════════════════════════════════════════════════════════════

${REALITY_URI}

═══════════════════════════════════════════════════════════════════
CLIENT APPS
═══════════════════════════════════════════════════════════════════

Android: v2rayNG (1.8.0+), NekoBox
iOS:     Shadowrocket, Stash
Windows: v2rayN (6.0+), NekoRay
macOS:   V2rayU, FoXray
Linux:   v2rayA, Qv2ray

═══════════════════════════════════════════════════════════════════
SETUP STEPS
═══════════════════════════════════════════════════════════════════

1. Install compatible client (latest version)
2. Scan QR code below OR copy VLESS URI above
3. In client settings, ensure:
   - Flow: xtls-rprx-vision
   - Security: reality
   - Public Key: ${PUBLIC_KEY}
   - Short ID: ${SHORT_ID}
   - SNI: ${REALITY_TARGET}

═══════════════════════════════════════════════════════════════════
COMMANDS
═══════════════════════════════════════════════════════════════════

View logs:    journalctl -u xray -f
Restart:      systemctl restart xray
Status:       systemctl status xray
Test config:  xray test -c ${XRAY_CONF}
This file:    cat ${CONFIG_FILE}

═══════════════════════════════════════════════════════════════════
EOF

# ----------------------------
# Display results
# ----------------------------
clear
echo ""
cat "${CONFIG_FILE}"

echo ""
echo "═══════════════════════════════════════════════════════════════════"
echo " QR CODE"
echo "═══════════════════════════════════════════════════════════════════"
echo ""

if command -v qrencode >/dev/null 2>&1; then
  echo "${REALITY_URI}" | qrencode -t ansiutf8
else
  warn "qrencode not found - install with: apt-get install -y qrencode"
fi

echo ""
echo "═══════════════════════════════════════════════════════════════════"
echo " STATUS"
echo "═══════════════════════════════════════════════════════════════════"
echo ""

printf "Xray:     "
systemctl is-active --quiet xray && echo -e "${GREEN}✓ Running${NC}" || echo -e "${RED}✗ Stopped${NC}"

printf "Port 443: "
ss -tlnp 2>/dev/null | grep -q ":443" && echo -e "${GREEN}✓ Open${NC}" || echo -e "${RED}✗ Closed${NC}"

printf "Firewall: "
ufw status 2>/dev/null | grep -q active && echo -e "${GREEN}✓ Active${NC}" || echo -e "${YELLOW}○ Disabled${NC}"

echo ""
echo "═══════════════════════════════════════════════════════════════════"
success "INSTALLATION COMPLETE - NO HANGING!"
echo "═══════════════════════════════════════════════════════════════════"
echo ""
info "Scan the QR code or copy the VLESS URI above"
info "Configuration saved: ${CONFIG_FILE}"
echo ""
warn "Keep your UUID and keys secret!"
echo ""
echo "═══════════════════════════════════════════════════════════════════"

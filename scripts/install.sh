#!/bin/bash
# Sendmoro server bootstrap: downloads the checksum-verified installer and
# either starts the web wizard on port 8090 or runs a full unattended setup.
#
# Mode 1 — Interactive Browser Setup Wizard:
#   curl -fsSL https://raw.githubusercontent.com/SagorWeb/smoro/main/scripts/install.sh | sudo bash
#
# Mode 2 — One-Line Automated / Marketplace Setup:
#   curl -fsSL https://raw.githubusercontent.com/SagorWeb/smoro/main/scripts/install.sh | sudo bash -s -- \
#     --hostname mail.yourdomain.com \
#     --email admin@yourdomain.com \
#     --password 'YourStrongPassword123!'
#
# All work happens inside main(), so a partly downloaded script runs nothing.

set -euo pipefail

readonly SCRIPT_URL="https://raw.githubusercontent.com/SagorWeb/smoro/main/scripts/install.sh"
readonly RELEASES="https://github.com/SagorWeb/smoro/releases"
readonly RELEASE_PUBKEY="9cbc6ce0001e1ea3d1f5bbf5a81ed9daae0b57af3f76768a4eae19a8ac9a89de"
readonly ASSET="sendmoro-installer-linux-amd64"
readonly UNIT="sendmoro-installer"
readonly BIN="/usr/local/sbin/sendmoro-installer"
readonly TOKEN_FILE="/opt/webmail/.install_token"
readonly PORT="8090"
readonly INSTALL_CMD="curl -fsSL ${SCRIPT_URL} | sudo bash"
TMP_DIR=""
AUTO_HOSTNAME="${SENDMORO_HOSTNAME:-}"
AUTO_EMAIL="${ADMIN_EMAIL:-}"
AUTO_PASSWORD="${ADMIN_PASSWORD:-}"
UPDATE_HOSTCTL=0

fail() {
  printf '\nSendmoro cannot install on this server.\n  %s\n\nInstall command:\n  %s\n' "$1" "$INSTALL_CMD" >&2
  exit 1
}

fetch() {
  curl --proto '=https' --tlsv1.2 -fsSL --retry 3 --retry-all-errors \
    --connect-timeout 15 --max-time 300 -o "$2" "$1"
}

verify_installer_signature() {
  local manifest="$1" archive="$2" work_dir="$3"
  [[ "$RELEASE_PUBKEY" =~ ^[0-9a-fA-F]{64}$ ]] ||
    fail "Installer release Ed25519 public key is not configured in install.sh."
  command -v openssl >/dev/null 2>&1 ||
    fail "OpenSSL is required to verify the Ed25519 signature of the Sendmoro installer."
  command -v python3 >/dev/null 2>&1 ||
    fail "Python 3 is required to parse the signed release manifest."

  python3 - "$manifest" "$archive" "$work_dir" "$RELEASE_PUBKEY" "$RELEASES" "$ASSET" <<'VERIFY_INSTALLER_PY'
import base64, hashlib, json, os, re, subprocess, sys

manifest_path, archive_path, work_dir, pub_hex, releases_base, asset = sys.argv[1:7]
with open(manifest_path, "r", encoding="utf-8") as f:
    doc = json.load(f)

version = str(doc.get("version", "")).strip()
build_raw = doc.get("build_number")
released_at = str(doc.get("released_at", "")).strip()
inst = (doc.get("download") or {}).get("installer_linux_amd64") or {}
url = str(inst.get("url", "")).strip()
want_sha = str(inst.get("sha256", "")).strip().lower()
sig_str = str(inst.get("signature", "")).strip()

if not version or not released_at or isinstance(build_raw, bool) or not isinstance(build_raw, int) or build_raw <= 0:
    raise SystemExit("release manifest missing valid version, build_number, or released_at")
expected_prefix = releases_base.rstrip("/") + "/download/"
expected_suffix = "/" + asset + ".tar.gz"
if not (url.startswith(expected_prefix) and url.endswith(expected_suffix)):
    raise SystemExit(f"release manifest installer URL is outside pinned repository: {url}")
if not re.fullmatch(r"[0-9a-f]{64}", want_sha):
    raise SystemExit("release manifest missing valid installer SHA-256")
if not sig_str:
    raise SystemExit("release manifest missing Ed25519 signature for installer_linux_amd64")

h = hashlib.sha256()
with open(archive_path, "rb") as f:
    for chunk in iter(lambda: f.read(1024 * 1024), b""):
        h.update(chunk)
got_sha = h.hexdigest().lower()
if got_sha != want_sha:
    raise SystemExit(f"installer SHA-256 mismatch (expected {want_sha}, got {got_sha})")

pub_raw = bytes.fromhex(pub_hex)
if len(pub_raw) != 32:
    raise SystemExit("invalid Ed25519 public key length")
try:
    sig_raw = bytes.fromhex(sig_str)
except ValueError:
    sig_raw = base64.b64decode(sig_str, validate=True)
if len(sig_raw) != 64:
    raise SystemExit("invalid Ed25519 signature length")

msg = f"sendmoro-installer-v1\n{version}\n{build_raw}\n{released_at}\n{got_sha}".encode("utf-8")
der_pub = bytes.fromhex("302a300506032b6570032100") + pub_raw
pub_file = os.path.join(work_dir, "installer-pub.der")
msg_file = os.path.join(work_dir, "installer-msg.bin")
sig_file = os.path.join(work_dir, "installer-sig.bin")
with open(pub_file, "wb") as f:
    f.write(der_pub)
with open(msg_file, "wb") as f:
    f.write(msg)
with open(sig_file, "wb") as f:
    f.write(sig_raw)

res = subprocess.run(
    ["openssl", "pkeyutl", "-verify", "-pubin", "-inkey", pub_file, "-keyform", "DER", "-rawin", "-in", msg_file, "-sigfile", sig_file],
    capture_output=True, text=True,
)
if res.returncode != 0:
    raise SystemExit(f"Ed25519 installer signature verification failed: {res.stderr.strip() or res.stdout.strip()}")
VERIFY_INSTALLER_PY
}

fetch_verified_installer() {
  local work_dir="$1"
  command -v python3 >/dev/null 2>&1 ||
    fail "Python 3 is required to parse the signed release manifest."
  command -v openssl >/dev/null 2>&1 ||
    fail "OpenSSL is required to verify the Ed25519 signature of the Sendmoro installer."
  fetch "${RELEASES}/latest/download/release.json" "${work_dir}/release.json" ||
    fail "Could not download the release manifest from GitHub."

  local url
  url=$(python3 - "${work_dir}/release.json" "$RELEASES" "$ASSET" <<'PARSE_URL_PY'
import json, sys
manifest_path, releases_base, asset = sys.argv[1:4]
with open(manifest_path, "r", encoding="utf-8") as f:
    doc = json.load(f)
url = str(((doc.get("download") or {}).get("installer_linux_amd64") or {}).get("url", "")).strip()
if url.startswith(releases_base.rstrip("/") + "/download/") and url.endswith("/" + asset + ".tar.gz"):
    print(url)
PARSE_URL_PY
  ) || true
  [ -n "$url" ] || fail "The release manifest has no valid installer download URL."

  fetch "$url" "${work_dir}/installer.tar.gz" || fail "Could not download the installer from GitHub."
  verify_installer_signature "${work_dir}/release.json" "${work_dir}/installer.tar.gz" "$work_dir" ||
    fail "The installer download failed cryptographic Ed25519 signature verification."
  tar -xzf "${work_dir}/installer.tar.gz" -C "$work_dir" "$ASSET" || fail "The installer archive is damaged."
  chmod 0755 "${work_dir}/${ASSET}"
}

parse_args() {
  while [ $# -gt 0 ]; do
    case "$1" in
      --as-root)
        shift
        ;;
      --update-hostctl)
        UPDATE_HOSTCTL=1
        shift
        ;;
      --hostname|-h)
        [ $# -ge 2 ] || fail "Missing value for $1 (e.g. --hostname mail.yourdomain.com)"
        AUTO_HOSTNAME="$2"
        shift 2
        ;;
      --hostname=*)
        AUTO_HOSTNAME="${1#*=}"
        shift
        ;;
      --email|--admin-email|-e)
        [ $# -ge 2 ] || fail "Missing value for $1 (e.g. --email admin@yourdomain.com)"
        AUTO_EMAIL="$2"
        shift 2
        ;;
      --email=*|--admin-email=*)
        AUTO_EMAIL="${1#*=}"
        shift
        ;;
      --password|--admin-password|-p)
        [ $# -ge 2 ] || fail "Missing value for $1 (e.g. --password 'YourStrongPassword')"
        AUTO_PASSWORD="$2"
        shift 2
        ;;
      --password=*|--admin-password=*)
        AUTO_PASSWORD="${1#*=}"
        shift
        ;;
      *)
        fail "Unknown argument: $1"
        ;;
    esac
  done

  if [ -n "$AUTO_HOSTNAME" ] || [ -n "$AUTO_EMAIL" ] || [ -n "$AUTO_PASSWORD" ]; then
    if [ -z "$AUTO_HOSTNAME" ] || [ -z "$AUTO_EMAIL" ] || [ -z "$AUTO_PASSWORD" ]; then
      fail "For one-line automated setup, provide all three: --hostname <fqdn> --email <admin-email> --password <password>"
    fi
  fi
}

become_root() {
  if [ "$(id -u)" -eq 0 ]; then
    return
  fi
  for arg in "$@"; do
    if [ "$arg" = "--as-root" ]; then
      fail "sudo ran, but this account is still not root (UID 0)."
    fi
  done
  if command -v sudo >/dev/null 2>&1 && sudo -n true 2>/dev/null; then
    exec sudo -E bash -c 'curl --proto =https -fsSL "$1" | bash -s -- --as-root "${@:2}"' _ "$SCRIPT_URL" "$@"
  fi
  fail "Root access is required. Run the install command below as root or with sudo."
}

print_url() {
  local run url
  run=$(systemctl show -p InvocationID --value "$UNIT" 2>/dev/null) || true
  [ -n "$run" ] || return 1
  url=$(journalctl _SYSTEMD_INVOCATION_ID="$run" -o cat --no-pager 2>/dev/null |
    sed -n 's/.*Open: \(https\{0,1\}:\/\/[^ ]*\).*/\1/p' | tail -n 1) || true
  [ -n "$url" ] || return 1
  printf '\nThe Sendmoro installer is running (protected with TLS & one-time setup token).\nOpen this link in your browser:\n\n    %s\n\n' "$url"
  echo "Note: Accept the temporary self-signed setup certificate warning in your browser."
  echo "If the page does not load, allow TCP port ${PORT} in your hosting provider's firewall."
}

installer_token() {
  tr -d ' \r\n' < "$TOKEN_FILE" 2>/dev/null || true
}

run_unattended_install() {
  echo ">>> Starting unattended Sendmoro setup for ${AUTO_HOSTNAME} (${AUTO_EMAIL})..."
  local resp http_code body tok payload_file
  tok="$(installer_token)"
  [ -n "$tok" ] || fail "Installer setup token is missing at ${TOKEN_FILE}."

  payload_file="$(mktemp "${TMP_DIR:-/tmp}/sendmoro-install-XXXXXX")"
  chmod 0600 "$payload_file"
  python3 -c 'import json,sys; print(json.dumps({"hostname":sys.argv[1],"admin_email":sys.argv[2],"admin_password":sys.argv[3]}))' \
    "$AUTO_HOSTNAME" "$AUTO_EMAIL" "$AUTO_PASSWORD" > "$payload_file" 2>/dev/null || {
    local esc_host esc_email esc_pass
    esc_host=$(printf '%s' "$AUTO_HOSTNAME" | sed 's/\\/\\\\/g; s/"/\\"/g')
    esc_email=$(printf '%s' "$AUTO_EMAIL" | sed 's/\\/\\\\/g; s/"/\\"/g')
    esc_pass=$(printf '%s' "$AUTO_PASSWORD" | sed 's/\\/\\\\/g; s/"/\\"/g')
    printf '{"hostname":"%s","admin_email":"%s","admin_password":"%s"}\n' "$esc_host" "$esc_email" "$esc_pass" > "$payload_file"
  }

  resp=$(curl -skS -w $'\n%{http_code}' -X POST "https://127.0.0.1:${PORT}/api/install" \
    -H "Content-Type: application/json" \
    -H "X-Setup-Token: ${tok}" \
    --data-binary @"$payload_file") || { rm -f "$payload_file"; fail "Could not reach local installer on port ${PORT}."; }
  rm -f "$payload_file"

  http_code=$(printf '%s\n' "$resp" | tail -n 1)
  body=$(printf '%s\n' "$resp" | sed '$d')
  if [ "$http_code" != "200" ]; then
    fail "Installer rejected configuration (HTTP ${http_code}): ${body}"
  fi

  local last_msg="" state status pct title log_line ssl_ready proto
  while true; do
    state=$(curl -fskS -H "X-Setup-Token: ${tok}" "https://127.0.0.1:${PORT}/api/status") || fail "Lost connection to local installer."
    status=$(printf '%s\n' "$state" | grep -o '"status":"[^"]*"' | head -n 1 | cut -d'"' -f4)
    pct=$(printf '%s\n' "$state" | grep -o '"percent":[0-9]*' | head -n 1 | cut -d: -f2)
    title=$(printf '%s\n' "$state" | grep -o '"title":"[^"]*"' | head -n 1 | cut -d'"' -f4)
    log_line=$(printf '%s\n' "$state" | grep -o '"log":"[^"]*"' | head -n 1 | cut -d'"' -f4)

    if [ -n "$log_line" ] && [ "${pct}:${log_line}" != "$last_msg" ]; then
      printf '[%3s%%] %s — %s\n' "${pct:-0}" "$title" "$log_line"
      last_msg="${pct}:${log_line}"
    fi

    if [ "$status" = "complete" ]; then
      ssl_ready=$(printf '%s\n' "$state" | grep -o '"ssl_ready":[a-z]*' | head -n 1 | cut -d: -f2)
      curl -fskS -X POST -H "X-Setup-Token: ${tok}" "https://127.0.0.1:${PORT}/api/delete" >/dev/null 2>&1 || true
      proto="https://"
      [ "$ssl_ready" = "true" ] || proto="http://"
      printf '\n✓ Sendmoro installation 100%% complete!\n'
      printf '  Webmail URL:     %s%s\n' "$proto" "$AUTO_HOSTNAME"
      printf '  Admin Dashboard: %s%s/admin\n' "$proto" "$AUTO_HOSTNAME"
      printf '  Admin Email:     %s\n\n' "$AUTO_EMAIL"
      return 0
    fi

    if [ "$status" = "error" ]; then
      fail "Provisioning failed at ${title}: ${log_line}"
    fi

    sleep 2
  done
}

main() {
  become_root "$@"
  parse_args "$@"

  [ "$(uname -m)" = "x86_64" ] || fail "Unsupported CPU ($(uname -m)). Sendmoro needs an x86_64 server."
  [ "$(ps -p 1 -o comm= 2>/dev/null)" = "systemd" ] || fail "systemd is not PID 1. Use a normal VPS or dedicated server."

  if [ "$UPDATE_HOSTCTL" -eq 1 ]; then
    TMP_DIR=$(mktemp -d)
    trap 'rm -rf "$TMP_DIR"' EXIT
    echo ">>> Downloading latest Ed25519-verified Sendmoro hostctl updater..."
    fetch_verified_installer "$TMP_DIR"
    "$TMP_DIR/$ASSET" --install-hostctl || fail "Could not update /usr/local/sbin/sendmoro-hostctl."
    printf '\n✓ /usr/local/sbin/sendmoro-hostctl is now up to date.\n  Future core Sendmoro updates will keep it synced automatically.\n\n'
    return 0
  fi

  if [ -e /opt/webmail/bin/webmail-api ] || [ -e /etc/systemd/system/sendmoro-api.service ]; then
    fail "Sendmoro is already installed on this server."
  fi

  if systemctl is-active --quiet "$UNIT"; then
    if [ -n "$AUTO_HOSTNAME" ]; then
      run_unattended_install
      return
    fi
    print_url || echo "The Sendmoro installer is already running at https://$(hostname -I | awk '{print $1}'):${PORT}/?token=$(installer_token)"
    return
  fi

  TMP_DIR=$(mktemp -d)
  trap 'rm -rf "$TMP_DIR"' EXIT

  echo ">>> Installing Sendmoro constitutes acceptance of the WPH Technologies LLC License, Terms & Privacy Policy (https://sendmoro.com/license · https://sendmoro.com/terms · https://sendmoro.com/privacy)."
  echo ">>> Downloading and verifying the Sendmoro installer..."
  fetch_verified_installer "$TMP_DIR"
  install -m 0755 "$TMP_DIR/$ASSET" "$BIN"

  # The installer opens every port when it enables UFW at the end. If UFW is
  # already on, open port 80 (for Let's Encrypt) and port 8090 only in interactive mode.
  if command -v ufw >/dev/null 2>&1 && ufw status 2>/dev/null | grep -q '^Status: active'; then
    ufw allow 80/tcp >/dev/null || fail "Could not open port 80 in UFW."
    if [ -z "$AUTO_HOSTNAME" ]; then
      ufw allow "${PORT}/tcp" >/dev/null || fail "Could not open port ${PORT} in UFW."
    fi
  fi

  local since bind_env=""
  since=$(date +%s)
  if [ -n "$AUTO_HOSTNAME" ]; then
    bind_env="--setenv=BIND_ADDR=127.0.0.1"
  fi
  # shellcheck disable=SC2086
  systemd-run --quiet --collect --unit="$UNIT" --setenv=HOME=/root $bind_env "$BIN" ||
    fail "Could not start the installer service."

  local _ tok
  for _ in $(seq 30); do
    tok="$(installer_token)"
    if [ -n "$tok" ] && curl -fsk -o /dev/null --max-time 2 -H "X-Setup-Token: ${tok}" "https://127.0.0.1:${PORT}/"; then
      if [ -n "$AUTO_HOSTNAME" ]; then
        run_unattended_install
        return
      fi
      if print_url; then
        return
      fi
    fi
    systemctl is-active --quiet "$UNIT" || break
    sleep 1
  done
  journalctl -u "$UNIT" --since "@${since}" -o cat --no-pager 2>/dev/null | tail -n 25 >&2 || true
  fail "The installer did not start. Its log is shown above."
}

main "$@"

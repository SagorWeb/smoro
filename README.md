# Sendmoro — Official Releases & Installer

**Sendmoro** is a 100% free, self-hosted email server and productivity suite developed and published by **WPH Technologies LLC** (Wyoming, United States) for Ubuntu 26.04 LTS (`x86_64` / `amd64`).

> **Distribution Model:** Sendmoro is **free proprietary (closed-source) software — not open source** — distributed as a SHA-256- and Ed25519-verified single statically compiled Go binary and pre-built web interface (`$0` forever for personal and internal business self-hosting, with unlimited users, mailboxes, and aliases on your server domain and zero license keys or telemetry).

## Quick Install (Ubuntu 26.04 LTS · `amd64`)

### Interactive HTTPS Setup Wizard (Port 8090)
```bash
curl -fsSL https://raw.githubusercontent.com/SagorWeb/smoro/main/scripts/install.sh | sudo bash
```

### Unattended CLI Setup
```bash
curl -fsSL https://raw.githubusercontent.com/SagorWeb/smoro/main/scripts/install.sh | sudo bash -s -- \
  --hostname mail.yourdomain.com \
  --email admin@yourdomain.com \
  --password 'YourStrongPassword123!'
```

By downloading or installing Sendmoro, you agree to the [Free Self-Hosted License & Terms](./LICENSE.md) and <https://sendmoro.com/terms>.

## Minimum Requirements

- Fresh **Ubuntu 26.04 LTS (`x86_64` / `amd64`)** server with `systemd` and public IPv4
- **2 GB RAM** minimum (**4 GB+ RAM** recommended for ClamAV, Flatcurve FTS, and WebAssembly Office)
- **10 GB+ free disk space** and a domain with DNS access

## Verification & Releases

All compiled binaries (`sendmoro-linux-amd64.tar.gz` and `sendmoro-installer-linux-amd64.tar.gz`) and `release.json` checksum manifests are published under **GitHub Releases**. Both the bootstrap installer and the Admin Console self-updater verify **SHA-256 checksums** and **Ed25519 signatures** before installing or swapping builds, with automated 35-second `/healthz` verification and automatic rollback on failure.

## Legal, Privacy & Security

- **License & Terms of Use:** [LICENSE.md](./LICENSE.md) · [EULA.md](./EULA.md) · <https://sendmoro.com/license>
- **Privacy & Optional External Services:** [PRIVACY_AND_SUBPROCESSORS.md](./PRIVACY_AND_SUBPROCESSORS.md) · <https://sendmoro.com/privacy>
- **Security & Vulnerability Disclosure:** [SECURITY.md](./SECURITY.md) · <https://sendmoro.com/.well-known/security.txt>
- **Third-Party Open-Source Notices:** [THIRD-PARTY-NOTICES.txt](./THIRD-PARTY-NOTICES.txt)
- **Website & Documentation:** <https://sendmoro.com> · <https://sendmoro.com/docs>
- **Contacts:** General <hello@sendmoro.com> · Legal, Privacy & Security <legal@sendmoro.com>

# Security Policy & Coordinated Vulnerability Disclosure

**Publisher:** WPH Technologies LLC (Wyoming, United States)  
**Product:** Sendmoro (<https://sendmoro.com>)  
**Security Contact:** <legal@sendmoro.com>  
**RFC 9116 Policy:** <https://sendmoro.com/.well-known/security.txt>

---

## 1. Supported Versions

Security fixes are released for the **latest published build** running on the supported target platform:

| Version / Target | Supported |
| --- | --- |
| Latest Sendmoro `v1.0.0` sequential build on Ubuntu 26.04 LTS (`x86_64` / `amd64`) | Yes |
| Older builds | No — please upgrade via Admin Console → Updates |

Server Operators remain responsible for applying both Sendmoro panel updates and Ubuntu host OS security patches promptly.

---

## 2. Reporting a Vulnerability

If you discover a security vulnerability in Sendmoro, please report it privately rather than opening a public GitHub issue:

- **Email:** <legal@sendmoro.com>
- **Include:** Affected build number, clear reproduction steps or proof-of-concept, potential impact, and any suggested remediation.
- **Response Goals:** We aim to acknowledge receipt within **72 hours**, triage severity promptly, and coordinate a verified patch release before public disclosure in alignment with international coordinated vulnerability disclosure practices (including RFC 9116 and EU Cyber Resilience Act vulnerability-handling principles).

Please do **not** exploit vulnerabilities beyond minimal proof-of-concept verification, access data belonging to third-party self-hosted servers, or perform denial-of-service testing against live servers you do not own.

---

## 3. Release Verification

Every official Sendmoro release archive is verified before installation or self-update using:
1. **SHA-256 checksums** published in `release.json`, and
2. **Ed25519 cryptographic signatures** verified by the Sendmoro binary and installer prior to staging, followed by a 35-second `/healthz` check with automatic rollback on failure.

---

## 4. Scope Boundary (Third-Party Self-Hosted Servers)

WPH Technologies LLC develops and publishes the Sendmoro software only. We do **not** host, administer, or have access to independent third-party servers running Sendmoro.

- **Abuse, spam, phishing, or compromised accounts on a third-party domain** must be reported directly to that domain's operator (`abuse@` / `postmaster@`) or its underlying hosting provider.
- **Upstream OS packages** (Postfix, Dovecot, Rspamd, PostgreSQL, Valkey, Nginx, ClamAV, Fail2ban) are maintained by Ubuntu and their respective upstream security teams.

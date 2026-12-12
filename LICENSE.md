# Sendmoro Free Self-Hosted Software License & Terms of Use

**Copyright (c) 2024–2027 WPH Technologies LLC. All Rights Reserved.**  
**Licensor:** WPH Technologies LLC, a Wyoming Limited Liability Company (United States)  
**Product:** Sendmoro (<https://sendmoro.com>)  
**Legal, Privacy & Security Contact:** <legal@sendmoro.com> · **General Contact:** <hello@sendmoro.com>

IMPORTANT: READ THIS AGREEMENT CAREFULLY BEFORE DOWNLOADING, INSTALLING, COPYING, OR USING THIS SOFTWARE. BY DOWNLOADING, INSTALLING, OR OPERATING SENDMORO ("SOFTWARE"), YOU ("LICENSEE", "CUSTOMER", OR "OPERATOR") AGREE TO BE BOUND BY THESE TERMS AND THE ONLINE TERMS AT <https://sendmoro.com/terms>. IF YOU DO NOT AGREE, DO NOT DOWNLOAD, INSTALL, OR USE THE SOFTWARE.

---

### 1. Nature of the Software, License Grant & Restrictions

1.1 **Free Proprietary Self-Hosted Binary (Not Open Source):** Sendmoro is **100% free ($0), proprietary (closed-source) software** distributed as a SHA-256- and Ed25519-verified single statically compiled Go binary (`linux/amd64`) and pre-built web interface. Sendmoro is **not** open-source software, though it interoperates with open standards (IMAP, SMTP, JMAP, CalDAV, CardDAV, WebDAV, Sieve, OIDC) and independent third-party open-source components listed in [`THIRD-PARTY-NOTICES.txt`](./THIRD-PARTY-NOTICES.txt).

1.2 **Self-Hosted License Grant:** Subject to your full compliance with this Agreement, Licensor grants you a worldwide, non-exclusive, non-transferable, royalty-free, revocable license to download, install, and execute the compiled binary distributions of the Software on server infrastructure owned, leased, or controlled by you ("Self-Hosted Infrastructure") solely for your own personal use or internal business/organizational communications, with unlimited internal users, mailboxes, and aliases and zero license keys, per-user fees, or phone-home license checks.

1.3 **Restrictions:** Except as expressly permitted by non-waivable applicable law or a separate written commercial agreement signed by Licensor, you shall **not**:
- Sell, resell, rent, lease, sublicense, or monetize the Software by offering hosted email, drive, or workspace accounts to external third-party customers as a commercial SaaS or multi-tenant hosting business;
- Redistribute, mirror, repackage, or publish modified or unmodified copies of the installer scripts, compiled binaries, or frontend bundles on third-party websites, marketplaces, or container registries;
- White-label the Software or remove, conceal, or alter copyright notices, license notices, third-party open-source attributions (including `THIRD-PARTY-NOTICES.txt` and Office/font notices), or `"Powered by Sendmoro"` attribution links;
- Reverse-engineer, decompile, disassemble, or create derivative software products from the proprietary portions of the Software (this restriction does not apply to third-party open-source components governed by their own licenses, including LGPL-3.0+ components as noted in `THIRD-PARTY-NOTICES.txt`).

1.4 **Ownership & Termination:** Licensor retains all right, title, and interest in and to the Software, source code, compiled binaries, UI assets, documentation, and trademarks ("Sendmoro"), excluding third-party open-source components governed by their respective upstream licenses. Your license rights terminate automatically upon material breach of Section 1.3 or Section 5.3.

---

### 2. Self-Hosted Model & Developer-Only Role

2.1 **On-Premise Software Only:** Sendmoro is provided strictly as downloadable, self-hosted software installed and executed exclusively on infrastructure controlled by Operator. Licensor does **not** operate hosted mail servers, provide cloud storage, manage DNS/SMTP relay, monitor traffic, or offer service-level agreements (SLAs).

2.2 **Data Sovereignty & Sole Data Controller Role:** Operator is the sole **Data Controller** (EU/UK GDPR), **Business** (US CCPA/CPRA), **Data Fiduciary** (India DPDP), and **Service Operator** for its deployment. Licensor has no custody, possession, access, or visibility into Operator's emails, passwords, contacts, files, calendar entries, booking pages, encryption keys, or database contents. Because Licensor processes no personal data on Operator's server, no Data Processing Agreement (DPA) or Business Associate Agreement (BAA) applies to Licensor.

2.3 **Optional External Endpoints:** Sendmoro contains zero telemetry, zero advertising, and zero license verification checks. Optional, operator-configurable endpoints (such as the public holiday feed `holiday.sendmoro.com`, optional end-to-end encrypted Web Push relay `push.sendmoro.com`, or administrator-configured AI APIs) are disclosed in [`PRIVACY_AND_SUBPROCESSORS.md`](./PRIVACY_AND_SUBPROCESSORS.md) and may be disabled or self-hosted by Operator.

---

### 3. Disclaimer of Warranties ("AS-IS")

3.1 **EXPRESS DISCLAIMER:** TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, THE SOFTWARE IS PROVIDED **"AS IS"** AND **"AS AVAILABLE"**, WITH ALL FAULTS AND WITHOUT WARRANTY OF ANY KIND.

3.2 LICENSOR DISCLAIMS ALL WARRANTIES AND CONDITIONS, WHETHER EXPRESS, IMPLIED, STATUTORY, OR COLLATERAL, INCLUDING THE IMPLIED WARRANTIES OF **MERCHANTABILITY**, **FITNESS FOR A PARTICULAR PURPOSE**, **SATISFACTORY QUALITY**, **QUIET ENJOYMENT**, **TITLE**, AND **NON-INFRINGEMENT**.

3.3 LICENSOR DOES NOT WARRANT THAT:
- THE SOFTWARE WILL OPERATE UNINTERRUPTED, SECURELY, OR ERROR-FREE;
- THE SOFTWARE WILL SATISFY OPERATOR'S SPECIFIC LEGAL, REGULATORY, OR COMPLIANCE REQUIREMENTS;
- EMAILS SENT THROUGH THE SOFTWARE WILL ACHIEVE INBOX DELIVERABILITY OR AVOID SPAM FILTERING OR IP BLOCKLISTING BY THIRD-PARTY PROVIDERS;
- LOST OR FORGOTTEN USER-MANAGED CRYPTOGRAPHIC KEYS, OPENPGP PASSPHRASES, OR ENCRYPTED VAULT RECOVERY KEYS CAN BE RECOVERED;
- THE SOFTWARE WILL BE IMMUNE FROM SECURITY VULNERABILITIES OR THIRD-PARTY ATTACKS.

3.4 **Mandatory Law:** Nothing in this Agreement excludes or limits any warranty or statutory right that cannot lawfully be excluded or limited under applicable mandatory law.

---

### 4. Limitation of Liability

4.1 **NO INDIRECT OR CONSEQUENTIAL DAMAGES:** TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, WPH TECHNOLOGIES LLC AND ITS MEMBERS, MANAGERS, OFFICERS, EMPLOYEES, AFFILIATES, AND CONTRIBUTORS SHALL NOT BE LIABLE TO OPERATOR OR ANY THIRD PARTY FOR ANY INDIRECT, INCIDENTAL, CONSEQUENTIAL, SPECIAL, PUNITIVE, OR EXEMPLARY DAMAGES (INCLUDING LOSS OF PROFITS, REVENUE, BUSINESS INTERRUPTION, DATA LOSS, MESSAGE CORRUPTION, DOWNTIME, SECURITY BREACHES, SERVER COMPROMISE, OR IP REPUTATION DAMAGE) ARISING OUT OF OR RELATED TO THE SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGES.

4.2 **LIABILITY CAP:** BECAUSE THE SOFTWARE IS PROVIDED FREE OF CHARGE ($0), TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, LICENSOR'S TOTAL AGGREGATE LIABILITY ARISING OUT OF OR RELATED TO THIS AGREEMENT OR THE SOFTWARE SHALL NOT EXCEED THE AMOUNT ACTUALLY PAID BY OPERATOR TO LICENSOR FOR THE SOFTWARE IN THE TWELVE (12) MONTHS PRECEDING THE CLAIM ($0 USD), OR WHERE A MANDATORY JURISDICTION REQUIRES A NON-ZERO STATUTORY CAP, THE MINIMUM AMOUNT PERMITTED BY APPLICABLE LAW.

4.3 **Mandatory-Law Carve-Out:** Nothing in this Agreement excludes or limits liability for death or personal injury caused by negligence, fraud, fraudulent misrepresentation, willful misconduct, gross negligence, or any other liability that cannot lawfully be excluded or limited under applicable mandatory law (including applicable EU, UK, or US consumer protection statutes).

---

### 5. Operator Compliance, Optional Features, AI & Acceptable Use

5.1 **Global Legal Compliance:** Operator agrees to operate its deployment in compliance with all applicable local, national, and international laws, including:
- **Anti-Spam & Communications Laws:** US CAN-SPAM Act (15 U.S.C. § 7701 et seq.), Canada CASL, EU ePrivacy Directive, UK PECR, Australian Spam Act 2003, Singapore Spam Control Act, and US ECPA;
- **Privacy & Data Protection Laws:** EU/UK GDPR, US CCPA/CPRA and state privacy laws, India DPDP Act, Singapore PDPA, Japan APPI, South Korea PIPA, China PIPL, Brazil LGPD, and Canada PIPEDA.

5.2 **Optional Administrator-Controlled Features & AI (EU AI Act Deployer Notice):** Optional capabilities—including **Read Receipts**, **Same-Server Read Receipts**, **Local Ollama or Remote BYOK AI APIs**, **Archive BCC**, **Legal Hold**, and the **Web Push Relay**—are disabled or operator-configurable by default. Sendmoro includes no hosted AI model and sends no content to Licensor AI servers. Operator is solely the **AI Deployer** (including under Regulation (EU) 2024/1689, the EU AI Act) and solely responsible for enabling, configuring, governing, disclosing, and obtaining any required consent for optional features or AI models in Operator's jurisdiction.

5.3 **Prohibited Uses:** Operator shall not use, or permit others to use, the Software to:
- Transmit unsolicited bulk email ("spam"), unlawful commercial solicitations, or deceptive messages;
- Forge or spoof email envelope headers or sender identities;
- Distribute malware, ransomware, phishing kits, or malicious attachments;
- Host, store, or transmit unlawful content, child sexual abuse material (CSAM), or material infringing third-party intellectual property rights;
- Operate an unauthenticated open mail relay or open proxy.

5.4 **Indemnification:** To the maximum extent permitted by applicable law, Operator agrees to defend, indemnify, and hold harmless WPH Technologies LLC and its affiliates from and against any third-party claims, liabilities, damages, fines, penalties, costs, and expenses (including reasonable attorneys' fees) arising out of or related to: (a) Operator's deployment, configuration, or operation of the Software, including any optional features or AI models enabled by Operator; (b) content, emails, files, or booking pages transmitted or stored on Operator's server; or (c) Operator's violation of applicable law or third-party rights.

---

### 6. Third-Party & Open-Source Components

6.1 The Software incorporates and orchestrates third-party open-source components (including Go and JavaScript libraries, WordCraft and GridCraft WebAssembly office engines under MIT / Apache-2.0, web fonts under SIL OFL 1.1 and Apache-2.0, `openpgp` under LGPL-3.0+, and independent system packages such as Postfix, Dovecot, Rspamd, PostgreSQL, Valkey, and Nginx). Full attribution, SPDX license notices, and LGPL-3.0+ compliance terms are provided in [`THIRD-PARTY-NOTICES.txt`](./THIRD-PARTY-NOTICES.txt).

6.2 ClamAV, where optionally installed, runs as an independent external system daemon under the GNU General Public License v2 (GPLv2). The Software does not statically or dynamically link to ClamAV libraries.

---

### 7. Law Enforcement, DSARs & Security Disclosure

7.1 **Law Enforcement & Data Requests:** Because Sendmoro is self-hosted software and WPH Technologies LLC has no custody, access, or decryption keys for Operator infrastructure, **all law enforcement requests, subpoenas, warrants, GDPR/CCPA data-subject requests, DMCA/abuse notices, and court orders must be directed exclusively to the Operator running the relevant domain/server**. Licensor cannot produce or delete third-party server data because Licensor does not possess it.

7.2 **Vulnerability Disclosure:** Security vulnerability reporting and supported build scope are detailed in [`SECURITY.md`](./SECURITY.md) and at <https://sendmoro.com/.well-known/security.txt> (<legal@sendmoro.com>).

---

### 8. Export Control & Sanctions

8.1 The Software includes standard cryptographic functionality (including AES-256-GCM, TLS 1.3, Argon2id, Ed25519, and OpenPGP Curve25519/RSA) subject to applicable export control laws, including the US Export Administration Regulations (EAR) and equivalent international dual-use regulations.

8.2 Operator represents and warrants that it is not located in, controlled by, or a national or resident of any embargoed or sanctioned jurisdiction, nor listed on any restricted party list maintained by the UN, US (OFAC), EU, or UK authorities, and will not export or use the Software in violation of applicable export or sanctions laws.

---

### 9. Governing Law & Jurisdiction

9.1 Subject to non-waivable mandatory local laws, this Agreement is governed by and construed in accordance with the laws of the **State of Wyoming, United States**, without regard to conflict-of-law principles, and the state or federal courts located in Wyoming shall have exclusive jurisdiction over disputes arising hereunder. The United Nations Convention on Contracts for the International Sale of Goods (CISG) does not apply.

---

### 10. Severability, No Waiver & Entire Agreement

10.1 **Severability:** If any provision of this Agreement is held invalid or unenforceable in any jurisdiction, that provision shall be enforced to the maximum extent permissible and the remaining provisions shall remain in full force and effect.

10.2 **No Waiver:** Failure by Licensor to enforce any right or provision does not constitute a waiver of that right or provision.

10.3 **Entire Agreement:** This Agreement, together with [`PRIVACY_AND_SUBPROCESSORS.md`](./PRIVACY_AND_SUBPROCESSORS.md), [`SECURITY.md`](./SECURITY.md), [`THIRD-PARTY-NOTICES.txt`](./THIRD-PARTY-NOTICES.txt), and our online Terms at <https://sendmoro.com/terms>, constitutes the entire agreement between Operator and Licensor regarding the self-hosted Software and supersedes prior understandings on the same subject, unless superseded by a separate signed written agreement.

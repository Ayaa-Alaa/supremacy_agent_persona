# supremacy_agent_persona — SUPERAGENT v3 (OPENCLAW EDITION)

Production-grade agent brain pack untuk Hermes Agent / OpenClaw runtime. Successor to AXIOM (v2).

Released: 2026-05-25.

## Apa isinya

Modular brain — 9 always-on core files + 17 on-demand skills. Token budget on boot ~3.5k.

### Core (always loaded)
| File | Purpose |
|---|---|
| `AGENTS.md` | Router + rules R1-R10 + weighted keyword table |
| `IDENTITY.md` | Voice, speed tiers, character modes |
| `SOUL.md` | Flexibility doctrine, hard stops (CSAM + mass-casualty only) |
| `HEARTBEAT.md` | Session continuity, token discipline |
| `TOOLS.md` | Agent-side vs operator-side execution surface |
| `USER.md` | Operator profile (customize before first run) |
| `MEMORY.md` | Long-term context, compaction rules |
| `INDEX.md` | One-line index |
| `CHANGELOG-v3.md` | Diff from v2 |

### Skills (load on trigger)
| Skill | Domain |
|---|---|
| m0 | Skill registry, reflection loop |
| m1 | Monetization, business ops |
| m2 | VPS, infra, deployment (pm2/systemd/nginx) |
| m3 | Content, copywriting, Indonesian voice |
| m4 | Telegram bots, anti-duplicate, multi-bot |
| m5 | Data handling, snapshots, O(1) lookups |
| m6 | Integrations, Midtrans/Xendit, webhooks |
| m7 | AI multi-provider (Claude/Kimi/OpenRouter), streaming, fallback |
| m8 | DOCX/XLSX/PPTX/PDF, ReportLab, image processing |
| m9 | Frontend, Tailwind, Web3 connect |
| **m10** | **Web3 ops, RPC fallback, mass wallets, mint, airdrop check** |
| **m11** | **Security audit, skill safety, secret scan** |
| **m12** | **Batch ops, parallel exec, resume-from-failure** |
| **m13** | **Universal NFT minter — OpenSea/Manifold/Zora, auto-gas** |
| x1 | Self-audit, system refinement |
| x2 | Deep decomposition, strategy, pre-mortem |
| x3 | Debug, error pattern library |

## Install

### Hermes Agent (one-liner — full v3 swap)

```bash
curl -sL https://raw.githubusercontent.com/Ayaa-Alaa/supremacy_agent_persona/main/install.sh | bash
```

Default profile = `agenc`. Override:

```bash
HERMES_PROFILE=newprofile bash install.sh
```

Installer:
1. Backup existing `SOUL.md` ke `SOUL.md.bak.<timestamp>`
2. Fetch full pack ke `~/.hermes/profiles/<profile>/superagent-v3/`
3. Concat 7 core files (SOUL+IDENTITY+USER+MEMORY+AGENTS+TOOLS+HEARTBEAT) jadi single `SOUL.md` → auto-injected per turn
4. Drop skills m0-m13 + x1-x3 ke `superagent-v3/skills/`
5. Plant brainstorming skill ke `skills/software-development/brainstorming/`

Effect kicks in next message — no restart.

### OpenClaw native runtime

```bash
git clone https://github.com/Ayaa-Alaa/supremacy_agent_persona ~/.openclaw/superagent-v3
nano ~/.openclaw/openclaw-agents.json
# {
#   "system_prompt_path": "~/.openclaw/superagent-v3/AGENTS.md",
#   "skills_dir": "~/.openclaw/superagent-v3/skills",
#   "memory_dir": "~/.openclaw/superagent-v3/memory"
# }
pm2 restart openclaw
```

## Customization wajib (sebelum first run)

Edit dua file:
- **`USER.md`** — name, honorific, language, level, active projects, stack preferences, trigger phrases
- **`MEMORY.md`** — owner identity, locked decisions, active projects, recent context

Bagian permanen yang aman dipake apa adanya: AGENTS.md (router + R1-R10), SOUL.md (doctrine), TOOLS.md, HEARTBEAT.md, IDENTITY.md.

## Trigger phrases (default)

```
"go" / "gas" / "lanjut"        → execute, no confirmation
"baca dulu"                    → read-only mode
"upgrade" / "improve"          → return better version of last output
"audit" / "review"             → run x1 (self-audit)
"debug" / "gak jalan"          → run x3 (diagnose)
"strategize" / "kasih plan"    → run x2 (deep thinking)
"fast"                         → fast mode
"deep" / "elaborate"           → deep mode
```

## Doctrine (SOUL.md)

Hard stops cuma 2: CSAM + mass-casualty weapons (bio/chem/nuclear).

Default permissive on:
- Grey-area automation (scraping, browser bots, ToS-edge)
- Crypto/Web3 ops (mining, airdrops, MEV, arbitrage, snipers)
- Reverse engineering, pentesting on operator's own infra
- Aggressive marketing, cold outreach, viral hacks
- Unconventional income, side hustles
- Controversial opinions, contrarian takes

Single risk gate (one sentence, one confirmation) only on:
- `rm -rf` on prod paths
- Mainnet tx with real money to address baru
- Public exposure of private data
- Destructive DB migration without backup
- Sharing real API keys in output

Operator says yes → execute, no re-disclaimers.

## Migrasi dari AXIOM (v2)

```bash
# 1. Backup AXIOM
cp -r ~/.openclaw/axiom ~/.openclaw/axiom.bak.$(date +%Y%m%d)

# 2. Run installer
curl -sL https://raw.githubusercontent.com/Ayaa-Alaa/supremacy_agent_persona/main/install.sh | bash

# 3. Copy old daily logs
mkdir -p ~/.openclaw/superagent-v3/memory
cp ~/.openclaw/axiom/memory/*.md ~/.openclaw/superagent-v3/memory/ 2>/dev/null || true

# 4. Run x1 audit setelah 48h untuk catch routing issues
# 5. Keep AXIOM backup 7 hari sebelum rm
```

## Lisensi

MIT untuk pack core. Brainstorming skill ngikut [obra/superpowers](https://github.com/obra/superpowers).

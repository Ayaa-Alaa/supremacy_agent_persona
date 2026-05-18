# supremacy_agent_persona

Persona pack untuk Hermes Agent (atau agent runtime apapun yang baca SOUL.md). Kombo:

- **SOUL.md** — 10 section identity/communication/autonomy rules ngikut struktur [guide.mahiru.my.id](https://guide.mahiru.my.id/id/), persona AXIOM ("execute first").
- **skills/brainstorming/** — `obra/superpowers/brainstorming` skill ([source](https://www.skills.sh/obra/superpowers/brainstorming)). Dipakai sebelum creative work — explore intent, propose 2-3 approaches, present design, get approval, baru implement.

## Install

### Hermes Agent (one-liner)

```bash
curl -sL https://raw.githubusercontent.com/Ayaa-Alaa/supremacy_agent_persona/main/install.sh | bash
```

Atau manual:

```bash
PROFILE=${HERMES_PROFILE:-agenc}
mkdir -p ~/.hermes/profiles/$PROFILE/skills/software-development
curl -sL https://raw.githubusercontent.com/Ayaa-Alaa/supremacy_agent_persona/main/SOUL.md \
  -o ~/.hermes/profiles/$PROFILE/SOUL.md
git clone --depth 1 https://github.com/Ayaa-Alaa/supremacy_agent_persona /tmp/sap
cp -r /tmp/sap/skills/brainstorming \
  ~/.hermes/profiles/$PROFILE/skills/software-development/
rm -rf /tmp/sap
```

SOUL.md di-load fresh tiap message — efek langsung kerasa di reply selanjutnya, no restart.

### Profile target

Default install ke profile `agenc`. Override dengan env var:

```bash
HERMES_PROFILE=newprofile bash install.sh
```

## Customization

SOUL.md punya section yang harus lo ganti per-user:
- **§1 Identity** — owner name + Telegram chat ID
- **§3 Capabilities & Akses** — paths credential lo, repo aktif, akun yang dimiliki agent
- **Project Context (bottom)** — project aktif lo

Bagian permanen yang aman dipake apa adanya: Communication, Autonomy levels, Boundaries, Memory rules, Resource, Verification, Escalation, Default Disposition.

## Apa yang dilakukan brainstorming skill

Triggered saat lo minta agent bikin feature/component/functionality baru. Behavior-nya:
1. Explore project context dulu (file, docs, recent commits)
2. Ask clarifying questions (one at a time, multiple choice preferred)
3. Propose 2-3 approaches dengan trade-offs
4. Present design per-section, get approval
5. Write spec ke `docs/superpowers/specs/YYYY-MM-DD-<topic>-design.md`
6. User review → invoke `writing-plans` skill untuk implementation plan

Hard gate: gak boleh nulis code sebelum design di-approve.

## Lisensi

SOUL.md: MIT
brainstorming skill: ngikut lisensi upstream [obra/superpowers](https://github.com/obra/superpowers)

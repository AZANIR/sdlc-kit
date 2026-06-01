# SDLC-Kit — універсальний Spec-Driven SDLC для Claude Code CLI

Пакет файлів, який перетворює Claude Code на повноцінний конвеєр розробки: від принципів
проєкту до релізу, з памʼяттю між сесіями. **Універсальний** — не привʼязаний до стека.
Передаєш цей пакет у проєкт, відкриваєш Claude Code — і він веде фічу через усі 8 фаз.

> Мовна політика: машинні інструкції (frontmatter, команди) — англійською; пояснення,
> ADR, рев'ю, реліз-ноти — українською.

## Швидкий старт
```bash
./scripts/install.sh /шлях/до/твого/проєкту
cd /шлях/до/твого/проєкту
# (опційно) памʼять: див. docs/MEMORY.md
# відкрий Claude Code і почни:
/constitution
```
Далі по черзі: `/specify` → `/plan` → `/tasks` → `/design` (якщо UI) → `/implement` →
`/review` → `/ship`. Зупинився? Скажи `/resume`.

## Що всередині
- **8 фаз** як локальні скіли (`.claude/skills/sdlc-*`) — каркас на основі ідей
  `genkovich/sdd` + `github/spec-kit`.
- **superpowers-core** — дисципліна brainstorm → plan → TDD → review на всіх фазах.
- **ui-ux-pro-max** — дизайн-документація та `design-system/MASTER.md`.
- **memory-manager (agentmemory)** — постійна памʼять між сесіями.
- **skill-cleaner** — `/skills-audit` тримає бандл скілів здоровим.
- **security-scan** — жорсткий шлюз безпеки в `/ship` (cherry-pick з ECC AgentShield).
- **code-graph (graphify)** — опційна навігація по великих кодових базах.

## Команди
| Команда | Фаза | Артефакт |
|---|---|---|
| `/constitution` | 0 | `memory/constitution.md` |
| `/specify` | 1 | `specs/<f>/spec.md` |
| `/plan` | 2 | `plan.md` + ADRs |
| `/tasks` | 3 | `tasks.md` |
| `/design` | 4 (UI) | `design-system/MASTER.md` |
| `/implement` | 5 | код + тести (TDD) |
| `/review` | 6 | `review.md` |
| `/ship` | 7 | реліз + security gate |
| `/resume` · `/memory-sync` · `/skills-audit` | — | службові |

## Документація
- `docs/ARCHITECTURE.md` — з чого складено й чому саме так.
- `docs/WORKFLOW.md` — покроковий процес.
- `docs/MEMORY.md` — налаштування памʼяті (нативно + MCP-фолбек).
- `CLAUDE.md` — головний авторитет: порядок фаз і вирішення конфліктів.
- `ATTRIBUTION.md` — джерела й ліцензії.

## Застереження
- Бюджет на описи скілів малий і мовчки обрізається → періодично `/skills-audit`.
- agentmemory потребує окремого сервера + нативного `iii-engine`; бенчмарки вендора
  self-reported; тримай MCP-фолбек напоготові (`docs/MEMORY.md`).
- `sdd` як база — рішення за дизайном, не за популярністю; ти підтримуєш власний форк.

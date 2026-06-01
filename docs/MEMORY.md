# Шар постійної пам'яті (agentmemory)

Памʼять — це те, що дозволяє роботі **переживати сесії та `/clear`**. Цей документ пояснює,
як її підняти, і що робити, якщо нативний рушій не запускається.

## Що це
- Локальний сервер `agentmemory` на `http://127.0.0.1:3111`.
- Сховище: **локальне** (SQLite) + векторні ембединги через `@xenova/transformers`
  (без зовнішніх API, працює офлайн).
- Recall між сесіями: на старті інжектиться контекст, на межах фаз і перед компакцією
  зберігаються чекпойнти.

## Важливі налаштування (вже зашиті в `.claude/settings.json`)
Апстрім має два recall-критичні дефолти **вимкненими** — ми їх вмикаємо:
```
AGENTMEMORY_INJECT_CONTEXT=true   # інжект контексту на старті
AGENTMEMORY_AUTO_COMPRESS=true     # автостиснення довгої памʼяті
AGENTMEMORY_SERVER_URL=http://127.0.0.1:3111
AGENTMEMORY_EMBEDDINGS=local
```

## Шлях A — нативний сервер (рекомендовано)
```bash
# 1) встанови CLI (приклад; звір з README agentmemory під свою ОС)
npm i -g @agentmemory/cli        # або відповідний пакет вендора
# 2) нативний рушій iii-engine (v0.11.2) — бінарник під ОС або Docker
#    (немає crates.io / winget; для Windows — ручний iii.exe або Docker)
# 3) запуск (SessionStart-хук робить це автоматично):
./scripts/memory-up.sh           # Linux/macOS
.\scripts\memory-up.ps1          # Windows
```
Перевірка: `curl http://127.0.0.1:3111/health`.

## Шлях B — MCP-фолбек (якщо нативний рушій не йде, особливо на Windows)
Якщо `iii-engine` не встановлюється, працюй через MCP-сервер:
```bash
npx -y @agentmemory/mcp
```
Додай його у MCP-конфіг Claude Code. **Якість recall нижча, але весь SDLC-процес працює.**

## Деградація без памʼяті
Якщо памʼять зовсім недоступна — пакет не падає. Джерелом правди стають файли на диску
(`.sdlc/state.json` + артефакти `specs/<feature>/`). Скіли про це прямо повідомляють і
продовжують роботу. `/resume` усе одно відновить фазу за файлами.

## Чесне застереження (EN)
agentmemory's headline benchmarks (e.g. 95.2% R@5, 92% fewer tokens) are **self-reported by
the vendor** and not independently reproduced. Treat them as vendor claims, not guarantees.
The native `iii-engine` is a separate binary dependency — plan for install friction,
especially on Windows, and keep the MCP fallback ready.

# Project Constitution — <project name>

> Non-negotiable, **testable** principles. Phases read this and must obey it.
> Кожен принцип має бути перевірюваним. Уникай розмитих формулювань.

## 1. Stack & runtime
- Language/runtime: <e.g. TypeScript 5 / Node 20>
- Package manager: <e.g. pnpm>

## 2. Testing policy
- [ ] TDD за замовчуванням (Red→Green→Refactor). Винятки: <none | список>
- [ ] Мінімальне покриття: <e.g. 80%>; CI падає нижче порогу.

## 3. Review policy
- [ ] Кожна фіча проходить /review перед /ship.
- [ ] Будь-який FAIL критерію приймання блокує реліз.

## 4. Security & compliance
- [ ] Жодних секретів у коді; security-scan на кожному /ship.
- [ ] Поріг блокування: <CRITICAL | HIGH>
- Дані/приватність: <вимоги, якщо є>

## 5. Architectural hard rules
- <e.g. немає прямих SQL-запитів поза шаром репозиторіїв>
- <e.g. усі зовнішні виклики — через інтерфейси>

## 6. Language policy
- Машинні інструкції (frontmatter, команди) — англійською.
- Людська проза (ADR, рев'ю, реліз-ноти, ця конституція) — українською.

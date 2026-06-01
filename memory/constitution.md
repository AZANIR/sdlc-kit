# Project Constitution — (заповнюється командою /constitution)

> Це стартовий файл. Запусти `/constitution`, щоб оркестратор провів коротке інтерв'ю й
> заповнив його перевірюваними принципами. Поки не заповнено — фази використовують
> розумні дефолти (TDD увімкнено, security-gate блокує на CRITICAL/HIGH).

## Дефолти до заповнення
- Testing: TDD за замовчуванням (Red→Green→Refactor).
- Review: кожна фіча проходить /review; будь-який FAIL блокує /ship.
- Security: security-scan на кожному /ship; поріг блокування = HIGH.
- Language: машинні інструкції — EN, людська проза — UK.

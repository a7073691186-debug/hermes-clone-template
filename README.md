# hermes-clone-template

Чистый шаблон для развёртывания Hermes под нового пользователя/друга **без клиентского контекста**.

## Что внутри
- `bootstrap/install.sh` — базовая установка Hermes + системный gateway
- `bootstrap/post-install-check.sh` — проверка здоровья после установки
- `templates/config.yaml` — безопасный базовый конфиг
- `templates/AGENTS.md` — стиль работы «делай и проверяй»
- `templates/USER.md` — пустой профиль пользователя
- `templates/MEMORY.md` — пустая системная память
- `scripts/hermes_stack_watchdog.py` — watchdog сервисов

## Что НЕ хранится
- sessions/
- memories с клиентскими данными
- knowledge/Obsidian
- токены, ключи, пароли

## Быстрый старт
```bash
bash bootstrap/install.sh
bash bootstrap/post-install-check.sh
```

После установки:
1. Вставить токены в `~/.hermes/.env`
2. Подключить платформы (`hermes gateway setup`)
3. Перезапустить gateway

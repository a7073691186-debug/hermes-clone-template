# hermes-clone-template

Чистый шаблон для развёртывания Hermes под нового пользователя/друга **без клиентского контекста**.

## Что внутри
- `bootstrap/install.sh` — базовая установка Hermes + системный gateway
- `bootstrap/post-install-check.sh` — проверка здоровья после установки
- `bootstrap/restore-obsidian.sh` — восстановление Obsidian-vault из backup
- `bootstrap/install-codex-hermes-team.sh` — установка расширения Codex+Hermes Team
- `templates/config.yaml` — безопасный базовый конфиг
- `templates/.env.example` — шаблон env с `OBSIDIAN_VAULT_PATH`
- `templates/AGENTS.md` — стиль работы «делай и проверяй»
- `templates/USER.md` — пустой профиль пользователя
- `templates/MEMORY.md` — пустая системная память
- `scripts/hermes_stack_watchdog.py` — watchdog сервисов

## Полный Hermes Mod Pack

Актуальный переносимый пакет лежит в [`releases/`](releases/README.md):

- `hermes-modpack-template_20260814_113854.tar.gz` — чистый архив с reusable skills, контрактом исполнения явных команд владельца, первичным опросом для `SOUL.md` нового бота и локальными цикличными backup-шаблонами.
- SHA-256 и restore-порядок — в [`releases/README.md`](releases/README.md).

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

### Восстановление Obsidian-базы (как у твоего старого Hermes)
```bash
bash bootstrap/restore-obsidian.sh /absolute/path/to/openclaw_knowledge_YYYYMMDD_HHMMSS.tar.gz
```

### Подключение Codex+Hermes Team (репо AlekseiUL)
```bash
bash bootstrap/install-codex-hermes-team.sh
```

После установки:
1. Вставить токены в `~/.hermes/.env`
2. Убедиться, что `OBSIDIAN_VAULT_PATH` указывает на нужный vault
3. Подключить платформы (`hermes gateway setup`)
4. При необходимости подключить MCP bridge из `codex-plus-hermes-team`
5. Перезапустить gateway

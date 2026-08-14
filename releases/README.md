# Hermes Mod Pack releases

## `hermes-modpack-template_20260814_113854.tar.gz`

Полный чистый Hermes Mod Pack для развёртывания нового контура.

**SHA-256:**

```text
8b047c46645936738fefdb99e53e1a7c98a785dbe532bc070590e003869c6773
```

### Включено

- стартовый контракт: явная команда владельца исполняется на точной цели, без самовольной подмены мониторингом, процентами или внутренними порогами;
- первичный опрос для создания утверждённого `SOUL.md` нового бота: роль, образ, характер, речь, рабочие границы и приватность;
- profile-parameterized локальные цикличные бэкапы через systemd user timer: daily safe-архивы с ротацией; encrypted full-state режим включается отдельно;
- reusable skills, безопасный конфиг, системные заметки и restore helper.

### Исключено

Архив не содержит `.env`, OAuth/auth-файлов, токенов, сессий, логов, runtime БД, кэшей, клиентских данных и медиа.

### Проверка и восстановление

```bash
sha256sum hermes-modpack-template_20260814_113854.tar.gz
# сверить с SHA-256 выше

tar -xzf hermes-modpack-template_20260814_113854.tar.gz
cd hermes-clean-recovery-template_modpack_20260814_113854
./restore_clean_hermes_template.sh
hermes setup
hermes doctor

# Включить локальные rotating backups уже в новом контуре:
bash ~/.hermes/templates/local-backup/install-local-backup.sh
```

Перед запуском gateway отдельно подключаются аккаунты и токены владельца. Их нельзя класть в этот репозиторий или в шаблон.

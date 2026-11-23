# claude-cleaner

Удаляет с компьютера Claude: приложение Claude Desktop, Claude Code, данные и
вход в аккаунт, данные claude.ai в браузерах, следы в системе — и выключает
телеметрию Claude на будущее, если его поставят снова. Можно и иначе: оставить
Claude, но выключить только телеметрию.

Перед запуском закройте браузеры.

## Mac

Откройте «Терминал» (Cmd+Пробел, наберите «Терминал», Enter), вставьте строку
и нажмите Enter:

```sh
curl -fsSL https://raw.githubusercontent.com/mttzzz/claude-cleaner-dist/main/mac.sh | sh
```

## Windows

Нажмите Win+X, выберите «Windows PowerShell» или «Терминал», вставьте строку и
нажмите Enter. Windows спросит разрешение — «Да».

```powershell
irm https://raw.githubusercontent.com/mttzzz/claude-cleaner-dist/main/win.ps1 | iex
```

## Дальше

Откроется меню. Нажимайте **Enter**, пока не появится «Готово» (три раза).

- Удаление необратимо: из Claude и с claude.ai вас выйдет, переписка
  останется на сервере Anthropic.
- Только выключить телеметрию, не удаляя Claude: в меню стрелкой вниз до
  «Выключить телеметрию, оставить Claude», затем Enter, Enter.
- Mac может спросить разрешение для Терминала (Finder, связка ключей) —
  «Разрешить». Если Mac переложит Claude в Корзину — очистите Корзину.
- Safari очищается вручную: Safari → Настройки → Конфиденциальность →
  Управлять данными веб-сайтов → claude.ai → Удалить.

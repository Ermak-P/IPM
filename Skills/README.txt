IPM — подключение скилов в DeepSeek Harness Desktop
==================================================

1. Где находятся скилы

В репозитории: Skills/<name>/SKILL.md. Хранятся только оригиналы.
Для локального проекта пример корня: C:/Git/IPM/Skills.
Файловый провайдер DSH прочитает эти файлы напрямую.

2. Настройка DSH Desktop

Открой файл профиля:

    C:\Users\ermakov_p\.dsh\profiles\desktop\cordis.patch.yml

Общий путь: $DSH_HOME/profiles/desktop/cordis.patch.yml.
Также файл можно открыть из настроек DSH, если версия UI предоставляет
кнопку Open configuration file.

Добавь новый элемент верхнего уровня к существующему YAML-списку:

- insert:
    - id: ipm-skill-filesystem
      name: '@deepseek-ai/dsh-skill-filesystem'
      config:
        providerName: ipm-skills
        includeDefaultRoots: false
        customSkillDirs:
          - 'C:/Git/IPM/Skills'

Укажи фактический абсолютный путь к Skills в твоём checkout.
Не заменяй весь cordis.patch.yml. Если запись ipm-skill-filesystem уже есть,
изменяй её, а не создавай вторую с тем же ID.

Это отдельный provider на уровне профиля. Он не меняет стандартный
skill-filesystem в preset и не дублирует его стандартные корни.
В Desktop штатный preset (например standard) предоставляет skill tool.
Не включай второй tool-skill, не переписывай config.plugins preset.
Отдельная установка npm-пакетов не нужна, если компоненты штатного
Desktop доступны.

Важно: customSkillDirs — конфигурация профиля, не текущего проекта.
Скилы будут видны в других сессиях того же desktop-профиля.
Абсолютный путь указывается только в локальной конфигурации DSH,
не в репозитории и не в SKILL.md. Относительный Skills не привязан
к cwd конкретной сессии. Для строго проектной области DSH ищет
.dsh/skills и .agents/skills в Git-корне, но данный вариант использует
запрошенную папку Skills напрямую без копирования или ссылок.

3. Проверка

Перезапусти DSH Desktop. Открой новую сессию в IPM с preset standard
или своим preset Harness, который уже предоставляет skill tool.
Введи /ipm-dotnet-development или отправь агенту обычный запрос:
«Загрузи ipm-dotnet-development инструментом skill, ничего не меняй».

В каталоге должны быть семь скилов:

- ipm-dotnet-development — C#/.NET, Coding.
- ipm-systematic-debugging — диагностика ошибок и регрессий.
- ipm-verification-before-completion — Verification.
- ipm-test-driven-development — NUnit и существующий TDD Enforcer.
- ipm-code-review — проверка плана или реализации.
- ipm-knowledge-management — Planning/Discovery, Knowledge и .ai.
- ipm-context-management — длительные сессии и большие объёмы данных.

Проверь успешную загрузку инструкций, а не только наличие файла
или пересказ модели. В трассировке инструмента должен появиться
skill({"name":"ipm-dotnet-development"}) либо событие прямой загрузки
через slash-команду. Если команда не предлагается UI, используй обычный
запрос к агенту и проверь вызов инструмента. Повтори для остальных имён.

Если каталог пуст, проверь путь, YAML, активный preset, журнал загрузки
провайдеров и наличие skill tool. В режиме без доступа к локальному
host пользовательский путь может быть недоступен.

4. Применение

Harness владеет фазами и проверками; скилы уточняют правила конкретной работы.
Superpowers, TDD Enforcer и Knowledge MCP сохраняют свои обязанности.
Не добавляй все тексты SKILL.md в системный промпт: загружай по необходимости.
Обновление оригиналов в Skills не требует повторной установки.
Проверь каталог/новую сессию после изменений, если они не видны сразу.

Формат параметров и модель регистрации сверены с исходниками версии
dsh-v0.3.0-rc.1 и официальной документацией. Реальная загрузка в
установленном Desktop требует локальной проверки.

Ссылки:
https://github.com/deepseek-ai/deepseek-harness/blob/dsh-v0.3.0-rc.1/packages/skill/skill-filesystem/src/index.ts
https://github.com/deepseek-ai/deepseek-harness/blob/dsh-v0.3.0-rc.1/packages/bundle/web-app/cordis.patch.yml
https://deepseek-harness.github.io/deepseek-harness/en/reference/subsystems/skills
https://deepseek-harness.github.io/deepseek-harness/en/develop/basic/publish

Расширение .txt у инструкции намеренное: DSH сканирует также плоские
.md в customSkillDirs, и README.md без skill-frontmatter вызвал бы
лишнее предупреждение. Условия подключения хранятся здесь, вне скилов.

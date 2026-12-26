# Командная разработка с Git и GitHub

| Моя роль | Репозиторий | Второй участник |
| --- | --- | --- |
| Владелец [организации](https://github.com/Ynchq-s-startup) и администратор | [Ynchq-s-startup/team-development-lab](https://github.com/Ynchq-s-startup/team-development-lab) | mapos312, разработчик |
| Разработчик | [mapos312-labs/team-development-lab](https://github.com/mapos312-labs/team-development-lab) | mapos312, администратор |

Мой аккаунт — [zxc-gule](https://github.com/zxc-gule).

## 1. Проект и сборка

В [первом коммите](https://github.com/Ynchq-s-startup/team-development-lab/commit/24afc5c) опубликована программа Mission Control на C. Она проверяет уровень кислорода и температуру реактора. Ветка по умолчанию — `main`. [README](README.md) содержит команды сборки и примеры запуска. [Файл исключений](.gitignore) исключает каталог сборки и временные файлы.

Сборку с нуля проверил в Windows с MinGW, GCC и sh. В Linux для этого используются `make clean`, `make` и `make test`. Шесть тестов телеметрии прошли с результатом `Result: 0 failure(s)`. Проверки версии и неизвестного аргумента также прошли. [Makefile](Makefile) учитывает разницу окончаний строк CRLF и LF при сравнении вывода.

## 2. Права участников

По данным GitHub API базовый доступ организации — `none`. Команда `developers` имеет право записи (`push`), в неё входит mapos312. Его итоговая роль в репозитории — Write. Это позволяет отправлять ветки и участвовать в ревью без административных прав.

Проверка записи в отдельные ветки — [ветка mapos312 в моём проекте](https://github.com/Ynchq-s-startup/team-development-lab/tree/test/mapos312-access) и [моя ветка в проекте напарника](https://github.com/mapos312-labs/team-development-lab/tree/test/access-check).

## 3. Защита main

В моём репозитории действует классическое правило защиты ветки. Перед слиянием требуется PR, одно одобрение другого участника и закрытие обсуждений. При изменении кода старые одобрения сбрасываются. Правило распространяется на администраторов. Удаление и принудительная перезапись запрещены. История линейная, из способов слияния включён только Squash and merge.

Я создал по новому локальному тестовому коммиту и выполнил `git push origin HEAD:main` в каждом проекте. Оба коммита остались в локальных тестовых ветках. Ниже приведены фрагменты вывода Git для аккаунта zxc-gule.

**Администратор в Ynchq-s-startup**, коммит `768fe35`

```text
remote: error: GH006: Protected branch update failed for refs/heads/main.
remote: - Changes must be made through a pull request.
To https://github.com/Ynchq-s-startup/team-development-lab.git
 ! [remote rejected] HEAD -> main (protected branch hook declined)
```

**Разработчик в mapos312-labs**, коммит `71a0eb4`

```text
remote: error: GH006: Protected branch update failed for refs/heads/main.
remote: - Changes must be made through a pull request.
To https://github.com/mapos312-labs/team-development-lab.git
 ! [remote rejected] HEAD -> main (protected branch hook declined)
```

## 4. Правила разработки

Через [PR №1](https://github.com/Ynchq-s-startup/team-development-lab/pull/1) добавил [правила разработки](CONTRIBUTING.md) и [шаблон PR](.github/pull_request_template.md). В этом PR с отчётом исправил имя файла правил на `CONTRIBUTING.md`. В проекте напарника я [проверил и одобрил документацию](https://github.com/mapos312-labs/team-development-lab/pull/1#pullrequestreview-6514830679).

## 5. Задачи и Pull Requests

**В своём проекте** я назначил mapos312 [задачу о выводе версии](https://github.com/Ynchq-s-startup/team-development-lab/issues/2) с меткой enhancement. В [PR №3](https://github.com/Ynchq-s-startup/team-development-lab/pull/3) реализация и тесты оформлены отдельными коммитами `8ee2943` и `193a5dc`. Описание содержит `Closes #2`.

**В проекте напарника** я реализовал [задачу о справке](https://github.com/mapos312-labs/team-development-lab/issues/2) в ветке `feature/help`. В [моём PR №3](https://github.com/mapos312-labs/team-development-lab/pull/3) отдельно добавлены [обработка --help](https://github.com/mapos312-labs/team-development-lab/commit/fbb317b) и [автоматическая проверка справки](https://github.com/mapos312-labs/team-development-lab/commit/8645368).

## 6. Ревью и исправления

Я [запросил проверку неизвестного аргумента](https://github.com/Ynchq-s-startup/team-development-lab/pull/3#discussion_r5061123714). Напарник добавил [тест для --vers](https://github.com/Ynchq-s-startup/team-development-lab/commit/03e197f). До повторного одобрения GitHub GraphQL API вернул для PR №3 следующие значения.

```json
{
  "headRefOid": "03e197fb22b80c11b8a169ae70e36f657adbc23f",
  "reviewDecision": "CHANGES_REQUESTED",
  "mergeStateStatus": "BLOCKED"
}
```

Проверил, что `--vers` возвращает 2, а `--version` выводит `mission-control 1.0` и возвращает 0. Закрыл обсуждение, [одобрил изменения](https://github.com/Ynchq-s-startup/team-development-lab/pull/3#pullrequestreview-6515313805) и выполнил Squash and merge. Все три коммита вошли в [один итоговый коммит](https://github.com/Ynchq-s-startup/team-development-lab/commit/7a6977b). Задача закрылась автоматически.

В проекте напарника [ревью выявило пробел в моём тесте](https://github.com/mapos312-labs/team-development-lab/pull/3#discussion_r5061160090). Справка могла потерять единицы измерения, а тест продолжал бы проходить. В [коммите 2f3daff](https://github.com/mapos312-labs/team-development-lab/commit/2f3daff) добавил две проверки `grep -Fq` для процентов и градусов Цельсия. Все четыре проверки справки прошли. Я [ответил в том же обсуждении](https://github.com/mapos312-labs/team-development-lab/pull/3#discussion_r5061239503) и запросил повторное ревью.

## Выводы

Прямой push был отклонён в обеих ролях. Обязательное ревью помогло найти два случая, которые пропускали первоначальные тесты — неверный аргумент и потерю единиц измерения. Исправления в тех же ветках сохранили связь между замечаниями и коммитами. После Squash and merge в основной ветке остался один коммит на задачу, а ход проверки можно восстановить по PR.

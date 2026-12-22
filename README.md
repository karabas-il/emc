# EMC — установочный модуль

EMC — веб-программа для ведения таблиц в MySQL на PHP. Таблицы, поля, их типы и права доступа описываются в самой базе (`tbls`, `fieldtbl`), и по этому описанию программа строит списки, поиск и формы ввода. Интерфейс редактируемый на иврите, английском или любом другом языке вместо них. У пользователей уровни доступа от 1 до 9.

Этот модуль ставит новую копию EMC на сервер Ubuntu с Apache, PHP и MySQL: создаёт базу, пользователя MySQL, папку сайта и первого администратора.

<img width="1910" height="920" alt="image" src="https://github.com/user-attachments/assets/66c46881-42a7-4055-9294-7577803c4ca4" />


<img width="1201" height="823" alt="image" src="https://github.com/user-attachments/assets/5d08242a-20e0-47d6-b670-ff72b313ae1d" />




> **Важно:** программа работает на **PHP 7.4**. Под PHP 8 она пока не запускается (несовместимости в коде), это в планах.

## Что внутри

| Путь | Что это |
|---|---|
| `install.sh` | скрипт установки |
| `app/` | файлы сайта со всеми исправлениями безопасности. Пути заменены метками `@@...@@`, установщик подставляет вместо них свои |
| `sql/schema.sql` | структура таблиц `tbls`, `fieldtbl`, `address`, `attach`, `main`, `country_codes` и базовые данные: описание таблиц и полей, список стран |

Тестовые таблицы `test`, `test1`, `test2`, `auto_test` и тестовые записи в пакет не входят. Таблицы `address`, `attach` и `main` создаются пустыми.

## Установка

```bash
git clone https://github.com/karabas-il/emc.git
cd emc
sudo bash install.sh NAME
```

Или из архива: `unzip emc_install.zip && cd emc_install && sudo bash install.sh NAME`.

`NAME` — имя копии, например `cars`. Тогда:

- файлы — `/var/www/html/cars`, адрес — `http://сервер/cars/`;
- база MySQL `cars` и пользователь MySQL `cars@localhost` со случайным паролем;
- файл подключения к базе — `/var/www/cars.p`, вне веб-каталога, права `640 root:www-data`;
- логи — `/var/www/html/cars/log`; доступ к этой папке по HTTP закрыт в Apache (в логах SQL с паролями);
- первый пользователь EMC `admin` с уровнем доступа 1 (root) и случайным паролем;
- в Apache доступ к `*.p` и к папке `log/` закрывается правилом `/etc/apache2/conf-available/emc-cars.conf`.

В конце скрипт выводит пароли. **Сохраните их сразу.**

### Параметры

```
--db NAME          имя базы                  (по умолчанию NAME)
--db-user USER     пользователь MySQL        (по умолчанию NAME)
--db-pass PASS     его пароль                (по умолчанию случайный)
--admin USER       первый пользователь EMC   (по умолчанию admin)
--admin-pass PASS  его пароль                (по умолчанию случайный)
--web-root DIR     веб-каталог               (по умолчанию /var/www/html)
--conf-dir DIR     куда писать NAME.p         (по умолчанию /var/www)
--mysql "OPTS"     как подключаться к MySQL под root, например "-uroot -pPASS"
--no-apache        не трогать Apache (тогда закройте log/ и *.p вручную)
```

Пример:
```bash
sudo ./install.sh cars --admin manager --admin-pass 'Secret123'
```

## Защита от ошибок

Если папка, база, пользователь MySQL или файл `NAME.p` уже существуют, скрипт **ничего не делает** и выходит с ошибкой. Перезаписать существующую копию он не может.

## Требования

- Ubuntu, Apache 2.4, **PHP 7.4** (PHP 8 не поддерживается) с расширением `mysqli`, MySQL 8 или MariaDB;
- запуск от root (`sudo`). Подключение к MySQL — как root через сокет (стандарт Ubuntu) или через `--mysql`.

## Удаление копии

Удаляет копию полностью: настройку Apache, файл подключения, папку (вместе с логами и вложениями), базу и пользователя MySQL. Вместо `NAME` подставьте имя копии, например `emc_test1`. **Данные удаляются безвозвратно**, при необходимости сначала сделайте дамп базы.

```bash
sudo a2disconf emc-NAME && sudo systemctl reload apache2
sudo rm -f /etc/apache2/conf-available/emc-NAME.conf /var/www/NAME.p
sudo rm -rf /var/www/html/NAME
sudo mysql -e "DROP DATABASE NAME; DROP USER 'NAME'@'localhost'"
```

Если при установке задавались `--db`, `--db-user`, `--web-root` или `--conf-dir`, используйте в командах эти значения.

## Возможные ошибки

- `sudo: ./install.sh: command not found` — у файла пропал флаг исполнения (бывает после копирования через Windows). Запускайте `sudo bash install.sh NAME` или выполните `chmod +x install.sh`.
- `ERROR 1819 ... password does not satisfy the current policy requirements` — пароль, заданный через `--db-pass`, не проходит политику MySQL. Нужны заглавные и строчные буквы, цифры и спецсимволы. Требования сервера: `sudo mysql -e "SHOW VARIABLES LIKE 'validate_password%'"`. Случайные пароли установщика эту политику проходят.
- Если файлы прошли через Windows и скрипт падает на первой строке, проверьте `file install.sh`; при `CRLF` исправьте: `sed -i 's/\r$//' install.sh`.

## Лицензия

MIT — см. файл [LICENSE](LICENSE). Программу можно свободно использовать, изменять и распространять с сохранением указания авторства. Предоставляется «как есть», без гарантий.

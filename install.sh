#!/bin/bash
# install.sh - installs a new EMC copy (PHP/MySQL table editor)
#
#   sudo ./install.sh NAME [options]
#
#   NAME                  copy name: folder /var/www/html/NAME, URL /NAME, database NAME
#
# Options (all optional):
#   --db NAME             database name             (default: NAME)
#   --db-user USER        MySQL user for the site   (default: NAME)
#   --db-pass PASS        its password              (default: random)
#   --admin USER          first EMC user, level 1   (default: admin)
#   --admin-pass PASS     its password              (default: random)
#   --web-root DIR        web root                  (default: /var/www/html)
#   --conf-dir DIR        where NAME.p with DB login is written, outside web root (default: /var/www)
#   Logs go to WEB_ROOT/NAME/log; Apache denies HTTP access to that folder.
#   --mysql "OPTS"        options for the mysql client as root (default: none = socket auth as root)
#   --no-apache           do not add the Apache rule that denies *.p files
#
# The script refuses to run if the folder, the database or the MySQL user already exist:
# it never overwrites an existing copy.

set -euo pipefail

PKG_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_SRC="$PKG_DIR/app"
SQL_FILE="$PKG_DIR/sql/schema.sql"

die()  { echo "ERROR: $*" >&2; exit 1; }
info() { echo "==> $*"; }
# random password that passes MySQL validate_password (upper, lower, digit, special, 16 chars)
pick() { head -c 256 /dev/urandom | tr -dc "$1" | head -c "$2"; }
rand() { printf "%s%s%s%s%s" "$(pick 'A-Z' 1)" "$(pick 'a-z' 1)" "$(pick '0-9' 1)" "$(pick '_.!@#-' 2)" \
                 "$(pick 'A-Za-z0-9' 11)" | fold -w1 | shuf | tr -d '\n'; }
sql_q(){ printf "%s" "$1" | sed "s/'/''/g; s/\\\\/\\\\\\\\/g"; }     # quote a value for SQL '...'
php_q(){ printf "%s" "$1" | sed "s/\\\\/\\\\\\\\/g; s/'/\\\\'/g"; }   # quote a value for PHP '...'

########################################################################## arguments
[ $# -ge 1 ] || { sed -n '2,21p' "$0"; exit 1; }
NAME="$1"; shift
DB=""; DB_USER=""; DB_PASS=""; ADMIN="admin"; ADMIN_PASS=""
WEB_ROOT="/var/www/html"; CONF_DIR="/var/www"
MYSQL_OPTS=""; APACHE=1

while [ $# -gt 0 ]; do
    case "$1" in
        --db)         DB="$2"; shift 2 ;;
        --db-user)    DB_USER="$2"; shift 2 ;;
        --db-pass)    DB_PASS="$2"; shift 2 ;;
        --admin)      ADMIN="$2"; shift 2 ;;
        --admin-pass) ADMIN_PASS="$2"; shift 2 ;;
        --web-root)   WEB_ROOT="${2%/}"; shift 2 ;;
        --conf-dir)   CONF_DIR="${2%/}"; shift 2 ;;
        --mysql)      MYSQL_OPTS="$2"; shift 2 ;;
        --no-apache)  APACHE=0; shift ;;
        *) die "unknown option: $1" ;;
    esac
done

DB="${DB:-$NAME}"; DB_USER="${DB_USER:-$NAME}"
DB_PASS="${DB_PASS:-$(rand)}"; ADMIN_PASS="${ADMIN_PASS:-$(rand)}"

APP_DIR="$WEB_ROOT/$NAME"
WEB="/$NAME"
LOG_DIR="$APP_DIR/log"
DB_CONF="$CONF_DIR/$NAME.p"
MYSQL="mysql $MYSQL_OPTS --default-character-set=utf8"

########################################################################## checks
[ "$(id -u)" -eq 0 ]                          || die "run as root (sudo)"
[[ "$NAME"    =~ ^[a-z][a-z0-9_]{1,30}$ ]]    || die "bad NAME '$NAME' (a-z, 0-9, _ ; starts with a letter)"
[[ "$DB"      =~ ^[A-Za-z][A-Za-z0-9_]{1,63}$ ]] || die "bad database name '$DB'"
[[ "$DB_USER" =~ ^[A-Za-z][A-Za-z0-9_]{1,31}$ ]] || die "bad MySQL user '$DB_USER'"
[[ "$ADMIN"   =~ ^[A-Za-z0-9_.-]{2,64}$ ]]    || die "bad admin user '$ADMIN'"
[ -d "$APP_SRC" ] && [ -f "$SQL_FILE" ]       || die "package is incomplete: app/ or sql/schema.sql missing"
command -v mysql >/dev/null                   || die "mysql client not found"
command -v php   >/dev/null                   || die "php not found"
php -m | grep -qi '^mysqli$'                  || die "PHP extension mysqli is not installed (apt install php-mysql)"
id www-data >/dev/null 2>&1                   || die "user www-data not found"
[ -d "$WEB_ROOT" ]                            || die "web root $WEB_ROOT not found"
[ ! -e "$APP_DIR" ]                           || die "$APP_DIR already exists"
[ ! -e "$DB_CONF" ]                           || die "$DB_CONF already exists"
$MYSQL -e "SELECT 1" >/dev/null 2>&1          || die "cannot connect to MySQL as root (use --mysql \"-uroot -pPASS\")"
[ -z "$($MYSQL -N -e "SHOW DATABASES LIKE '$DB'")" ] || die "database $DB already exists"
[ "$($MYSQL -N -e "SELECT COUNT(*) FROM mysql.user WHERE user='$DB_USER'")" = "0" ] || die "MySQL user $DB_USER already exists"

info "Installing EMC copy '$NAME'"
echo "    folder   : $APP_DIR   (URL $WEB/)"
echo "    database : $DB   (MySQL user $DB_USER@localhost)"
echo "    DB login : $DB_CONF"
echo "    logs     : $LOG_DIR"

########################################################################## 1. database
info "Creating database and MySQL user"
$MYSQL <<SQL
CREATE USER '$DB_USER'@'localhost' IDENTIFIED BY '$(sql_q "$DB_PASS")';
CREATE DATABASE \`$DB\` DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci;
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, DROP, INDEX ON \`$DB\`.* TO '$DB_USER'@'localhost';
FLUSH PRIVILEGES;
SQL

info "Loading tables and base data"
$MYSQL "$DB" < "$SQL_FILE"

info "Creating EMC user '$ADMIN' (permission 1 = root)"
ADMIN_MD5=$(printf "%s" "$ADMIN_PASS" | md5sum | cut -d' ' -f1)
$MYSQL "$DB" <<SQL
INSERT INTO address (fullname_eng, fullname_heb, address_username, MD5_password, user_password, permission,
                     email_validation_date, user_validation_date)
VALUES ('$(sql_q "$ADMIN")', '$(sql_q "$ADMIN")', '$(sql_q "$ADMIN")', '$ADMIN_MD5', '$(sql_q "$ADMIN_PASS")', 1,
        CURDATE(), CURDATE());
SQL

########################################################################## 2. files
info "Copying files to $APP_DIR"
cp -a "$APP_SRC" "$APP_DIR"
# paths in the code: placeholders -> this copy
grep -rlZ '@@' "$APP_DIR" --include=*.p --include=*.php --include=*.html | xargs -0 -r sed -i \
    -e "s#@@APP_DIR@@#$APP_DIR#g" -e "s#@@WEB@@#$WEB#g" \
    -e "s#@@LOG_DIR@@#$LOG_DIR#g" -e "s#@@DB_CONF@@#$DB_CONF#g"
! grep -rq '@@APP_DIR@@\|@@WEB@@\|@@LOG_DIR@@\|@@DB_CONF@@' "$APP_DIR" || die "placeholders left in $APP_DIR"

info "Writing DB login file $DB_CONF"
umask 027
cat > "$DB_CONF" <<PHP
<?php
# DB connection for EMC copy '$NAME' (created by install.sh). Kept outside the web root.
\$link_DB = mysqli_connect('localhost', '$(php_q "$DB_USER")', '$(php_q "$DB_PASS")', '$(php_q "$DB")')
    or die('DB connection failed');
mysqli_set_charset(\$link_DB, 'utf8');
?>
PHP
umask 022
chown root:www-data "$DB_CONF"; chmod 640 "$DB_CONF"

info "Setting permissions"
chown -R root:root "$APP_DIR"
find "$APP_DIR" -type d -exec chmod 755 {} +
find "$APP_DIR" -type f -exec chmod 644 {} +
mkdir -p "$APP_DIR/attach" "$APP_DIR/xls_tmp"
chown www-data:www-data "$APP_DIR/attach" "$APP_DIR/xls_tmp"
chmod 700 "$APP_DIR/attach" "$APP_DIR/xls_tmp"
mkdir -p "$LOG_DIR"
chown www-data "$LOG_DIR"; chmod 775 "$LOG_DIR"

########################################################################## 3. Apache: deny *.p
if [ "$APACHE" = 0 ]; then
    echo "WARNING: --no-apache: $LOG_DIR is inside the web root - deny HTTP access to it by hand"
fi
if [ "$APACHE" = 1 ]; then
    if [ -d /etc/apache2/conf-available ] && command -v a2enconf >/dev/null; then
        info "Apache: denying direct access to *.p and to $LOG_DIR"
        cat > "/etc/apache2/conf-available/emc-$NAME.conf" <<APACHE
# EMC copy '$NAME': include files (*.p) hold code and must never be served
<Directory "$APP_DIR">
    <FilesMatch "\.p\$">
        Require all denied
    </FilesMatch>
</Directory>
# logs hold SQL (incl. passwords): no HTTP access at all
<Directory "$LOG_DIR">
    Require all denied
</Directory>
APACHE
        a2enconf -q "emc-$NAME"
        apachectl configtest && systemctl reload apache2
    else
        echo "WARNING: Apache not found - deny *.p files and the log/ folder in your web server by hand"
    fi
fi

########################################################################## 4. check
info "Checking PHP syntax"
bad=0
while IFS= read -r -d '' f; do php -l "$f" >/dev/null 2>&1 || { echo "  syntax error: $f"; bad=1; }; done \
    < <(find "$APP_DIR" -name '*.php' -print0)
php -l "$DB_CONF" >/dev/null || bad=1
[ "$bad" = 0 ] || echo "WARNING: PHP syntax errors above"

cat <<DONE

================================================================
 EMC copy '$NAME' installed.

   URL          : http://<server>$WEB/
   EMC user     : $ADMIN
   EMC password : $ADMIN_PASS
   MySQL        : $DB_USER / $DB_PASS  (database $DB, saved in $DB_CONF)

 Save the passwords now - they are not stored anywhere else
 (the EMC password is also in table address, as in all copies).
================================================================
DONE

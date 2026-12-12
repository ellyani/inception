#!/bin/bash

set -e

echo "Starting MariaDB..."

mysqld_safe --datadir=/var/lib/mysql &
MYSQL_PID=$!

echo "Waiting for MariaDB..."

until mysqladmin ping -h127.0.0.1 --silent; do
    sleep 2
done

echo "Checking database..."

DB_EXISTS=$(mysql -u root -e "SHOW DATABASES LIKE '${MYSQL_DATABASE}';" | grep "${MYSQL_DATABASE}" || true)

if [ -z "$DB_EXISTS" ]; then

    echo "Running first-time setup..."

    mysql -u root << EOF
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;

CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';

GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';

FLUSH PRIVILEGES;
EOF

    echo "Setup done."
else
    echo "Database already exists, skipping setup."
fi

echo "Stopping temporary MariaDB..."

mysqladmin -u root shutdown || true

wait $MYSQL_PID || true

echo "Starting final MariaDB..."

exec mysqld_safe

#!/bin/bash

set -e

echo " A iniciar o processo de configuração do MariaDB..."

mysqld_safe --datadir=/var/lib/mysql &
echo " Aguardando o MariaDB iniciar..."

exec mysqld_safe --datadir=/var/lib/mysql
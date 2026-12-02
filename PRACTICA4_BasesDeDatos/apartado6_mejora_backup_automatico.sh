#!/bin/bash

set -o pipefail
umask 077

FECHA=$(date +%Y-%m-%d_%H-%M-%S)

mariadb-dump iroom | gzip > /var/backups/iroom/backup_iroom_$FECHA.sql.gz
#!/bin/bash
set -e

cd /backup
fileName="${MYSQL_DATABASE}_$(date +%Y%m%d_%H%M%S)"

#备份
mysqldump -uroot -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE" > "$fileName.sql"
tar -czf "$fileName.tar.gz" "$fileName.sql"
rm -f -- "$fileName.sql"

#删除文件
if [ "$BACKUP_AUTO_DELETE" = "true" ]; then
    keepDays=${BACKUP_KEEP_DAYS:-180}
    if [ "$keepDays" -gt 0 ]; then
        echo "Start delete backup files older than $keepDays days"
        find . -type f -name "*.tar.gz" ! -newermt "$keepDays days ago" -delete
        echo "Delete finished"
    fi
fi

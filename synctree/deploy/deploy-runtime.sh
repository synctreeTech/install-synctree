#!/bin/bash

### logrotate
cat /root/deploy/logrotate-synctree.conf > /etc/logrotate.d/synctree-nginx-logs &&

LOG_BASE_DIR="/home/ubuntu/apps/synctree-runtime/logs"

mkdir -p $LOG_BASE_DIR/$HOSTNAME

export SYNCTREE_LOG_PATH="/home/ubuntu/apps/synctree-runtime/logs/$HOSTNAME/"

cat /opt/nginx-config/runtime.conf \
    | sed -e "s#\${POD_NAME}#${HOSTNAME}#g" \
    > /etc/nginx/sites-enabled/runtime.conf

### add crontab
(crontab -l 2>/dev/null; echo "00 00 * * * /usr/sbin/logrotate -f /root/deploy/logrotate-synctree.conf > /dev/null 2>&1") | crontab -
(crontab -l 2>/dev/null; echo "00 00 * * * find /home/ubuntu/apps/synctree-*/logs -mtime +7 -delete > /dev/null 2>&1") | crontab -

### nginx conf
cat /root/deploy/nginx.conf > /etc/nginx/nginx.conf &&

### php-cli php.ini
cat /root/deploy/php-runtime.ini > /etc/php/8.1/cli/php.ini &&

### synctree config
chown -R www-data:root /home/ubuntu/apps/synctree-*/logs &&
chown -R www-data:root /home/ubuntu/apps/synctree-*/logs/$HOSTNAME/ &&
chown -R www-data:root /home/ubuntu/user-storage &&
chown -R www-data:root /home/ubuntu/shared &&
cat /root/deploy/config.ini > /home/ubuntu/apps/secure/config.ini &&
cat /root/deploy/private_key.pem > /home/ubuntu/apps/secure/rsa/private_key.pem &&
cat /root/deploy/credentials > /home/ubuntu/.synctree/credentials &&
cat /root/deploy/server.ini > /home/ubuntu/.synctree/server.ini &&
cat /root/deploy/connectionPools.ini > /home/ubuntu/.synctree/connectionPools.ini &&

### add hosts
if [ -f "/root/deploy/hosts" ]; then
    cat /root/deploy/hosts >> /etc/hosts
fi &&

/usr/sbin/service cron start &&
/usr/local/bin/syrt &&
nginx -g 'daemon off;'


#!/bin/bash

### add crontab
(crontab -l 2>/dev/null; echo "00 00 * * * /usr/sbin/logrotate -f /root/deploy/logrotate-synctree.conf > /dev/null 2>&1") | crontab -
(crontab -l 2>/dev/null; echo "00 00 * * * find /home/ubuntu/apps/synctree-*/logs -mtime +7 -delete > /dev/null 2>&1") | crontab -

### nginx conf
cat /root/deploy/nginx.conf > /etc/nginx/nginx.conf &&

### copy .env
cat /root/deploy/plan-control-env > /home/ubuntu/apps/synctree-plan-control/.env &&

### synctree config
cat /root/deploy/config.ini > /home/ubuntu/apps/secure/config.ini &&
cat /root/deploy/private_key.pem > /home/ubuntu/apps/secure/rsa/private_key.pem &&
cat /root/deploy/credentials > /home/ubuntu/.synctree/credentials &&

### php-cli php.ini
# blockstore에서 쓰는 것과 같음
cat /root/deploy/php-81.ini > /etc/php/8.1/cli/php.ini &&
cat /root/deploy/php-81.ini > /etc/php/8.1/fpm/php.ini &&

### plan-control bugfix (1.0.5 버전 부터는 수정되어 주석 처리 필요)
sed -i 's/tls-enable/tls-ca-cert/g' /home/ubuntu/apps/synctree-plan-control/app/Libraries/Credentials.php

### execute init command
php /home/ubuntu/apps/synctree-plan-control/artisan synctree:init &&

## log 권한 수정
chown -R www-data:root /home/ubuntu/apps/synctree-*/logs &&

### start services
/usr/sbin/service cron start &&
/usr/sbin/service php8.1-fpm start &&
nginx -g 'daemon off;'


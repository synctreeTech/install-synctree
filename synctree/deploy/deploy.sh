#!/bin/bash

### add crontab
(crontab -l 2>/dev/null; echo "00 00 * * * /usr/sbin/logrotate -f /root/deploy/logrotate-synctree.conf > /dev/null 2>&1") | crontab -
(crontab -l 2>/dev/null; echo "00 00 * * * find /home/ubuntu/apps/synctree-*/logs -mtime +7 -delete > /dev/null 2>&1") | crontab -

### nginx conf
cat /root/deploy/nginx.conf > /etc/nginx/nginx.conf &&

### php-fpm php.ini
cat /root/deploy/php.ini > /etc/php/7.3/fpm/php.ini &&

### synctree config
chown -R www-data:root /home/ubuntu/apps/synctree-*/logs &&
chown -R www-data:root /home/ubuntu/user-storage &&
chown -R www-data:root /home/ubuntu/shared &&
cat /root/deploy/config.ini > /home/ubuntu/apps/secure/config.ini &&
cat /root/deploy/private_key.pem > /home/ubuntu/apps/secure/rsa/private_key.pem &&
cat /root/deploy/credentials > /home/ubuntu/.synctree/credentials &&
cat /root/deploy/providerConfig.json > /home/ubuntu/.synctree/providerConfig.json &&

### add hosts
if [ -f "/root/deploy/hosts" ]; then
    cat /root/deploy/hosts >> /etc/hosts
fi &&

echo "\nenv[SYNCTREE_LOG_FILENAME] = \$SYNCTREE_LOG_FILENAME" >> /etc/php/7.3/fpm/pool.d/www.conf

/usr/sbin/service cron start && 
/etc/init.d/php7.3-fpm start && 
nginx -g 'daemon off;'


#!/bin/bash

### add crontab
(crontab -l 2>/dev/null; echo "00 00 * * * find /home/ubuntu/apps/synctree-*/logs -mtime +7 -delete > /dev/null 2>&1") | crontab -

### php-cli php.ini
cat /root/deploy/php-runtime.ini > /etc/php/8.1/cli/php.ini &&

### synctree config
chown -R www-data:root /home/ubuntu/apps/synctree-*/logs &&
cat /root/deploy/credentials > /home/ubuntu/.synctree/credentials &&

### service ###
(crontab -l 2>/dev/null; echo "* * * * * php /usr/local/bin/syrn schedule:run:bizunit production > /dev/stdout 2>&1") | crontab -
cron -f

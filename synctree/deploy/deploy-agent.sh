#!/bin/bash
### deploy-agent config
cat /root/deploy/deploy-agent-env > /home/ubuntu/apps/synctree-deploy-agent/.env &&

### synctree config
cat /root/deploy/credentials > /home/ubuntu/.synctree/credentials &&

### execute init command
php /home/ubuntu/apps/synctree-deploy-agent/artisan synctree:init &&
chown ubuntu:ubuntu /home/ubuntu/apps/synctree-deploy-agent/config/synctree.php &&

## log 권한 수정
chown -R www-data:root /home/ubuntu/apps/synctree-*/logs &&

### only Sender Agent(운영은 주석처리) ###
(crontab -l 2>/dev/null; echo "* * * * * php /home/ubuntu/apps/synctree-deploy-agent/artisan deploy:projects > /dev/null 2>&1") | crontab -

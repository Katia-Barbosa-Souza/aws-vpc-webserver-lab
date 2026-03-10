#!/bin/bash
dnf install -y httpd mariadb105 php php-mysqlnd unzip
wget https://aws-tc-largeobjects.s3.us-west-2.amazonaws.com/CUR-TF-100-RESTRT-1/267-lab-NF-build-vpc-web-server/s3/lab-app.zip
unzip lab-app.zip -d /var/www/html/
chown -R apache:apache /var/www/html/
systemctl enable httpd
systemctl start httpd
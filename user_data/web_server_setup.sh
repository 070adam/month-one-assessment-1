#!/bin/bash
yum update -y
yum install -y httpd
systemctl enable httpd
systemctl start httpd

PRIVATE_IP=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
echo "<h1>TechCorp Web Server</h1><p>Private IP: ${PRIVATE_IP}</p>" > /var/www/html/index.html
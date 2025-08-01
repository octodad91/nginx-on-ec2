#!/bin/bash
yum update -y
amazon-linux-extras install docker -y
service docker start
usermod -a -G docker ec2-user

echo "Hello from EC2 via Docker NGINX!" > /home/ec2-user/index.html

docker run -d --name nginx \
  -v /home/ec2-user/index.html:/usr/share/nginx/html/index.html \
  -p 80:80 nginx

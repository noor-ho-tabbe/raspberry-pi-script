#!/bin/bash
#创建数据目录
sudo mkdir -p /data/work/jenkins
#设置权限
sudo chown -R 1000:1000 /data/work/jenkins

#运行docker容器
docker run \
  -itd \
  --name jenkins \
  -u root \
  -p 9801:8080 \
  -p 9802:50000 \
  -v /data/work/jenkins:/var/jenkins_home \
  --restart always \
  jenkins4eval/jenkins
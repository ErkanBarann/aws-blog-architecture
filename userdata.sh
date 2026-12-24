#!/bin/bash
apt-get update -y
apt-get install git -y
apt-get install python3 -y
cd /home/ubuntu/
git clone https://github.com/ErkanBarann/aws-blog-architecture.git
cd /home/ubuntu/aws-blog-architecture/BlogDjango
apt install python3-pip -y
apt-get install python3.8-dev default-libmysqlclient-dev -y
apt-get install libjpeg-dev zlib1g-dev -y -qq
pip3 install -r requirements.txt
cd /home/ubuntu/aws-blog-architecture/BlogDjango/src
# settings.py reads its values from .env (see .env.example).
# Store the file content as an SSM SecureString; the instance role needs ssm:GetParameter.
# Requires the AWS CLI on the image.
aws ssm get-parameter --name /blog/env --with-decryption --query Parameter.Value --output text > .env
python3 manage.py collectstatic --noinput
python3 manage.py makemigrations
python3 manage.py migrate
python3 manage.py runserver 0.0.0.0:80
# Django Blog on AWS

Capstone project for the AWS part of my AWS & DevOps training (TechPro Education, 2025). The project covers the AWS infrastructure and the deployment of a Django blog app.

![Architecture](AWS-thema-Project.png)

## Architecture

- **Network:** own VPC with public and private subnets, NAT instance, S3 endpoint
- **Compute:** EC2 Auto Scaling Group (Ubuntu 22.04) behind an Application Load Balancer, configured through a launch template and `userdata.sh`
- **Database:** RDS for MySQL in private subnets
- **Storage:** S3 bucket for media files, second bucket as static failover page
- **Delivery:** CloudFront and Route 53 with failover routing, TLS certificate from ACM
- **Events:** S3 upload triggers a Lambda function that writes the object name to DynamoDB

Security groups only allow the path ALB → EC2 → RDS.

## Repository structure

```text
BlogDjango/
  src/                  Django app, .env.example
  S3_Static_Website/    failover page
  lambda_function.py    S3 event → DynamoDB
  requirements.txt
userdata.sh             EC2 bootstrap script
```

## Configuration

All settings are read from `BlogDjango/src/.env`. Copy `.env.example`, set your own values and do not commit the file. On EC2, `userdata.sh` loads it from the SSM Parameter Store.

## Limitations

This is a learning project. For real use I would:

- describe the infrastructure as code with Terraform
- run the app with Gunicorn and NGINX instead of the Django development server
- keep the S3 media bucket private and serve it through CloudFront only

## Author

Erkan Baran, Metzingen, Germany

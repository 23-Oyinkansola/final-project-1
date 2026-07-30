Terraform-based AWS infrastructure for  a growing e-commerce website platform. This project provisions networking, compute, database, storage, serverless, monitoring, and CI/CD — built to move an e-commerce website off a single VPS onto a scalable, using AWS setup.

# Architecture Overview
I designed a scalable AWS environment for an e-commerce website, following the architecture flow from the project given - Internet through CloudFront, into an Application Load Balancer, then to EC2 in an Auto Scaling Group, connecting to RDS, S3, and Lambda, with monitoring and IAM tying everything together - I included CloudFront as an optional bonus. Traffic distributes from the load balancer to EC2 instances in an Auto Scaling Group. The application servers connect to an RDS database for data storage and S3 for file storage. I placed everything inside a custom VPC with CIDR 10.0.0.0/16, using 2 public subnets for the ALB and NAT Gateway, and 2 private subnets for EC2 and RDS. I also configured an Internet Gateway, NAT Gateway, and route tables to control traffic flow.
For the services, I chose ALB because it handles traffic spikes during promotions with health checks. The Auto Scaling Group runs 2 instances normally and can scale up to 4 based on CPU usage. RDS is in private subnets with automated backups enabled - I set retention to 1 day to stay within my free tier aws limits. S3 stores product images and user uploads with versioning and lifecycle rules - I set it to move older files to Infrequent Access after 90 days to save costs. Lambda logs upload events whenever a file is uploaded to S3. API Gateway exposes this Lambda as a REST API. I set up CloudWatch alarms for EC2 CPU, RDS CPU, and instance health, with SNS email alerts. IAM roles follow least privilege for EC2, Lambda, and deployment.
For security, I made sure RDS has no public access. Secrets like the database password aren't hardcoded anywhere in the code - they're supplied through a local terraform.tfvars file that's excluded from GitHub, and through GitHub Secrets for the CI/CD pipeline. Security groups only allow traffic from ALB to EC2 and EC2 to RDS, nothing skips a layer. The ALB currently runs over HTTP; adding HTTPS with an ACM certificate is a next step I'd take before any real production use.
To keep costs down, I used t3.micro/t3.small instances which are free tier eligible, and sized RDS to db.t3.micro after AWS rejected my first attempt at a larger size. Auto Scaling helps me only pay for what I need. S3 lifecycle rules reduce storage costs and CloudFront minimizes data transfer fees. Lambda is pay-per-use so there's no idle cost. I estimate monthly costs around $150-185 outside Free Tier, though most of this project stayed within Free Tier limits during testing.
For disaster recovery, RDS has automated backups enabled (1-day retention, within Free Tier). S3 versioning is enabled and I can recreate everything using Terraform, since the entire infrastructure is defined as code.
Finally, I set up GitHub Actions for CI/CD. Whenever I push to main, it runs terraform validate and plan automatically.

# Prerequisites
-AWS account with admin access
-AWS CLI configured with 'aws configure'

# Setup instruction
-Clone my project repository
-Configure AWS
-Initialize terraform,review change
-Deploy

# Terraform command I Used
- terraform init :downloads the providers and sets up the working directory.
- terraform validate :checks that the configuration is written correctly.
- terraform plan : shows what will be created before anything actually runs.
- terraform apply : creates the infrastructure on AWS.
- terraform destroy : destroy everything down when I'm done testing.

# Deployment Guide
- Run terraform init to set things up.
- Run terraform plan and check what it says it's going to create.
- Run terraform apply and type yes to confirm.
- Since I built this on Free Tier, I ran terraform destroy once I finished testing, so nothing kept running and costing money.


# Challenges Encountered
I ran into a lot of real errors while building this:
- I accidentally duplicated some resources (like a subnet or an Auto Scaling Group written twice), which Terraform rejected until I found and removed the duplicate
- I mixed up variable types a few times, writing string instead of list(string) for things like subnet CIDR blocks
- I didn't realize at first that each module has its own separate variables file, so a variable I declared in one module wasn't automatically available in another
- When I got to deploying RDS, AWS rejected my settings because they went past Free Tier limits — I had to lower the backup retention period and switch to a smaller, Free Tier eligible instance size

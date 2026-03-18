#  Infrastructure Drift Detection & Auto Remediation using Terraform & AWS Lambda

##  Project Objective

This project demonstrates how to detect and automatically remediate infrastructure drift in AWS environments using **Terraform (Infrastructure as Code)** and **AWS Lambda (Serverless Automation)**.

---

##  Problem Statement

In many organizations, infrastructure is managed using Terraform. However, engineers sometimes make **manual changes from the AWS Console**, causing **configuration drift**.

This project ensures:

-  Drift Detection  
-  Automatic Correction  
-  Continuous Compliance  

---

##  Technologies Used

- Terraform  
- AWS Lambda  
- Amazon EventBridge  
- Amazon CloudWatch  
- AWS EC2  
- AWS S3  
- AWS IAM  

---

##  Architecture

```
Terraform → AWS Infrastructure
        ↓
Manual Changes (Drift)
        ↓
EventBridge (Scheduled Trigger)
        ↓
Lambda Function
        ↓
Auto Remediation
        ↓
CloudWatch Logs
```

##  Project Structure

```
drift-detection-project/
 ├── main.tf
 ├── variables.tf
 ├── outputs.tf
 ├── lambda/
 │    └── lambda_function.py
 └── screenshots/
```

---

##  Implementation Steps

###  Step 1: Provision Infrastructure using Terraform

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

 Screenshots:
#### terraform plan
![Terraform Plan](img/terraform-plan.png)

---  
#### terraform apply
![Terraform Apply](img/terraform-apply.png)

---

###  Step 2: Infrastructure Created

Resources created:

- EC2 Instance  
- Security Group  
- S3 Bucket  

 Screenshots:
#### EC2 Instance
![EC2 Instance](img/instance.png)  
#### Security Group
![Security Group](img/security-group.png) 
#### S3 Bucket 
![S3 Bucket](img/s3-bucket.png)

---

###  Step 3: Simulate Drift

Manual changes performed:

- Added Port 80 in Security Group  
- Changed Security Group Name  

 Screenshots:
#### Port Added
![Port Added](img/port-add.png) 
#### SG Name Changed 
![SG Name Changed](img/security-group-name-change.png)

---

###  Step 4: Detect Drift using Terraform Plan

```bash
terraform plan
```

Terraform detects configuration drift.

 Screenshot:
#### Drift Detection
![Drift Detection](img/manully-plan-after-change-sg.png)

---

###  Step 5: Configure Auto Remediation

- Created Lambda function  
- Scheduled using EventBridge:  

```
rate(5 minutes)
```

 Screenshot:
#### Lambda Test
![Lambda Test](img/lambada-test.png)

---

###  Step 6: Auto Remediation

Lambda automatically fixes:

- Removes unauthorized port 80  
- Restores EC2 tag  

 Screenshot:
#### SG Fixed
![SG Fixed](img/sg-remove-after-success-lambada-test.png)

---

###  Step 7: Logging

All logs are stored in CloudWatch.

 Screenshot:
#### CloudWatch Logs
![CloudWatch Logs](img/cloud-watch-logs.png)

---

##  Lambda Function Code

```python
import boto3

ec2 = boto3.client('ec2')

def lambda_handler(event, context):
    instance_id = "REPLACE_INSTANCE_ID"
    sg_id = "REPLACE_SG_ID"

    # Restore EC2 tag
    ec2.create_tags(
        Resources=[instance_id],
        Tags=[{'Key': 'Env', 'Value': 'Dev'}]
    )

    # Remove unwanted port 80 rule
    ec2.revoke_security_group_ingress(
        GroupId=sg_id,
        IpPermissions=[{
            'IpProtocol': 'tcp',
            'FromPort': 80,
            'ToPort': 80,
            'IpRanges': [{'CidrIp': '0.0.0.0/0'}]
        }]
    )

    print("Drift Remediated Successfully")
```

---

##  IAM Policy for Lambda

```json
{
  "Effect": "Allow",
  "Action": [
    "ec2:CreateTags",
    "ec2:DeleteTags",
    "ec2:DescribeInstances",
    "ec2:DescribeSecurityGroups",
    "ec2:RevokeSecurityGroupIngress"
  ],
  "Resource": "*"
}
```

---

##  Workflow

```
Terraform Apply → Infrastructure Created
        ↓
Manual Changes (Drift)
        ↓
Terraform Plan detects drift
        ↓
EventBridge triggers Lambda
        ↓
Lambda fixes drift
        ↓
Logs stored in CloudWatch
```

---

##  Results

-  Drift successfully detected  
-  Automatic remediation implemented  
-  Logs verified in CloudWatch  
-  No manual intervention required  

---

##  Future Improvements

- Integrate AWS Config for real-time drift detection  
- Use Terraform Remote Backend (S3 + DynamoDB)  
- Automate Terraform execution via Lambda  

---

##  Conclusion

This project ensures **infrastructure consistency and security** by automatically detecting and fixing configuration drift using AWS services and Terraform.

---

##  Author

**Riyaj Kalawant**

---


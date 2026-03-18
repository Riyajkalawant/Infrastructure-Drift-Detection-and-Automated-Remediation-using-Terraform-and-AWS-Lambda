import boto3

ec2 = boto3.client('ec2')

def lambda_handler(event, context):
    instance_id = "i-06ea2024a4745652c"
    sg_id = "sg-037895a962d2b14b8"

    # Fix EC2 Tag
    ec2.create_tags(
        Resources=[instance_id],
        Tags=[
            {'Key': 'Env', 'Value': 'Dev'}
        ]
    )

    # Fix Security Group (remove port 80)
    ec2.revoke_security_group_ingress(
        GroupId=sg_id,
        IpPermissions=[
            {
                'IpProtocol': 'tcp',
                'FromPort': 80,
                'ToPort': 80,
                'IpRanges': [{'CidrIp': '0.0.0.0/0'}]
            }
        ]
    )

    print("Drift Remediated Successfully")

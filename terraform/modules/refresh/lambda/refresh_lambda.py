import boto3, os, logging
logger = logging.getLogger()
logger.setLevel(logging.INFO)

def handler(event, context):
    asg_name = os.environ.get("ASG_NAME")
    if not asg_name:
        return {"error": "ASG_NAME not set"}
    client = boto3.client("autoscaling")
    resp = client.start_instance_refresh(
        AutoScalingGroupName=asg_name,
        Preferences={"MinHealthyPercentage": 90}
    )
    logger.info(f"Started refresh: {resp}")
    return resp

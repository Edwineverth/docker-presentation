import json
import os
import time


def handler(event, context):
    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(
            {
                "message": "hola desde Lambda (python slim + awslambdaric)",
                "event": event,
                "aws_region": os.environ.get("AWS_REGION"),
                "timestamp": time.time(),
            }
        ),
    }


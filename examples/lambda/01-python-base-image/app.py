import json
import os
import time


def handler(event, context):
    who = None
    if isinstance(event, dict):
        who = event.get("who")

    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(
            {
                "message": "hola desde Lambda (python base image)",
                "who": who or "unknown",
                "function_name": getattr(context, "function_name", None),
                "aws_region": os.environ.get("AWS_REGION"),
                "timestamp": time.time(),
            }
        ),
    }


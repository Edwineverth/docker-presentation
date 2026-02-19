import json
import os
import time


def handler(event, context):
    # Los handlers de Lambda reciben:
    # - `event`: el payload de invocación (ya parseado como objeto Python)
    # - `context`: metadata de ejecución (function name, request id, etc.)
    who = None
    if isinstance(event, dict):
        who = event.get("who")

    # Para Lambda (y para pruebas locales vía RIE), el runtime espera una respuesta
    # serializable. Usar `statusCode/headers/body` sigue el patrón "Lambda proxy".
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

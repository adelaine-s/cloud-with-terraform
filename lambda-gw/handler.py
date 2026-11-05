import json
import os


def lambda_handler(event, context):
    http = event.get("requestContext", {}).get("http", {})
    body = {
        "message": "hello from lambda",
        "stage": os.environ.get("STAGE"),
        "method": http.get("method"),
        "path": event.get("rawPath"),
        "query": event.get("queryStringParameters"),
    }
    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(body),
    }

import json

def lambda_handler(event, context):
    "Sample Lambda function that returns a success message"
    return {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Success! Lambda function executed successfully.',
            'status': 'OK'
        }),
        'headers': {
            'Content-Type': 'application/json'
        }
    }

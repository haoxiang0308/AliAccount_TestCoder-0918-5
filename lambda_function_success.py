import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event dict that contains information about the triggering event
    context (object): The context object that provides runtime information
    
    Returns:
    dict: A response object with statusCode and body
    """
    # Create the response
    response = {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Success!',
            'status': 'completed'
        }),
        'headers': {
            'Content-Type': 'application/json'
        }
    }
    
    return response
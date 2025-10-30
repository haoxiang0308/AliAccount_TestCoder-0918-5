def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event object passed to the Lambda function.
    context (object): The context object passed to the Lambda function.
    
    Returns:
    dict: A dictionary containing the status code and success message.
    """
    return {
        'statusCode': 200,
        'body': 'Success: Lambda function executed successfully!'
    }
from django.shortcuts import render
from django.http import HttpResponse
import logging

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

def sample_view(request):
    """
    A Django view that renders a template.
    """
    try:
        # Sample context data to pass to the template
        context = {
            'title': 'Sample Django View',
            'message': 'This is a sample view that renders a template.',
            'items': ['Item 1', 'Item 2', 'Item 3'],
        }
        
        # Log the request
        logger.info(f"Rendering template for request: {request.path}")
        
        # Render the template with context
        return render(request, 'sample_template.html', context)
    
    except Exception as e:
        logger.error(f"Error in sample_view: {str(e)}")
        return HttpResponse("An error occurred while rendering the template.", status=500)


def another_view(request):
    """
    Another example Django view.
    """
    context = {
        'page_title': 'Another Page',
        'content': 'This is another example view.'
    }
    
    return render(request, 'another_template.html', context)
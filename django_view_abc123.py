from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view example with additional functionality
def another_view(request):
    """
    Another example Django view with more functionality.
    """
    # You can add logic here to process data
    import datetime
    current_time = datetime.datetime.now()
    
    context = {
        'page_title': 'Dynamic Page',
        'current_time': current_time,
        'message': 'Welcome to this dynamic page!'
    }
    
    return render(request, 'another_template.html', context)
from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    # Context data to pass to the template
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)


def another_view(request):
    """
    Another example view that renders a different template.
    """
    context = {
        'page_title': 'Another Page',
        'content': 'This is another page rendered by Django.'
    }
    
    return render(request, 'another_template.html', context)


# Example of a view with URL parameters
def detail_view(request, item_id):
    """
    A view that accepts parameters from the URL.
    """
    context = {
        'item_id': item_id,
        'item_name': f'Item {item_id}',
        'description': f'Details for item {item_id}'
    }
    
    return render(request, 'detail_template.html', context)
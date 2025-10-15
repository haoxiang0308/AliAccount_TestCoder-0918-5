from django.shortcuts import render
from django.http import HttpResponse

def my_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'My Page',
        'content': 'This page is rendered by a Django view.',
        'data': ['Example item 1', 'Example item 2', 'Example item 3']
    }
    return render(request, 'my_template.html', context)
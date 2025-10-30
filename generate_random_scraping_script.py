#!/usr/bin/env python3
"""
Script to create a randomly named Python file with web scraping functionality
"""
import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def create_scraping_script(filename):
    """Create the web scraping script with the given filename"""
    scraping_code = '''#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except Exception as e:
        return f"Error scraping {{url}}: {str(e)}"

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Scraping page titles...")
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {{url}}")
        print(f"Title: {{title}}")
        print("-" * 50)

if __name__ == "__main__":
    main()
'''
    
    with open(filename, 'w') as f:
        f.write(scraping_code)
    
    print(f"Created scraping script: {filename}")

def main():
    random_filename = generate_random_filename()
    create_scraping_script(random_filename)
    print(f"Successfully created randomly named Python script: {random_filename}")

if __name__ == "__main__":
    main()
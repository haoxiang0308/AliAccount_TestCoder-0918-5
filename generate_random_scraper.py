import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def create_scraper_script(filename):
    """Create the web scraper script with BeautifulSoup"""
    script_content = '''import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Send GET request to the URL
            response = requests.get(url)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML content
            soup = BeautifulSoup(response.text, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
                titles.append({'url': url, 'title': title})
            else:
                titles.append({'url': url, 'title': 'No title found'})
                
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({'url': url, 'title': f'Error: {e}'})
    
    return titles

def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',       # Example domain
    ]
    
    print("Scraping page titles...")
    results = scrape_page_titles(urls)
    
    # Print results
    for result in results:
        print(f"URL: {result['url']}")
        print(f"Title: {result['title']}")
        print("-" * 50)

if __name__ == "__main__":
    main()
'''
    
    with open(filename, 'w') as file:
        file.write(script_content)
    
    print(f"Created scraper script: {filename}")

if __name__ == "__main__":
    random_filename = generate_random_filename()
    create_scraper_script(random_filename)
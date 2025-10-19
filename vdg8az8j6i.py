#!/usr/bin/env python3
"""
Web Page Title Scraper
This script scrapes titles from web pages using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
            
            results.append((url, title))
            print(f"Title for {url}: {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    return results

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',
        'github.com',  # Note: will auto-add https://
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    
    print("\nScraping completed. Results:")
    for url, title in titles:
        print(f"- {url}: {title}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\nRandom filename generated: {random_filename}")
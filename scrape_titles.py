#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrapes the title of a webpage from the given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Return the text content of the title tag, stripped of extra whitespace
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"An error occurred: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrapes titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    titles = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        titles[url] = title
        print(f"Title: {title}\n")
    
    return titles

def generate_random_filename(extension=".py"):
    """
    Generates a random filename with the given extension.
    
    Args:
        extension (str): File extension to use
        
    Returns:
        str: Randomly generated filename
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

if __name__ == "__main__":
    # Example usage
    print("Page Title Scraper using BeautifulSoup")
    print("-" * 40)
    
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",       # Example domain
    ]
    
    # Scrape titles from the example URLs
    titles = scrape_multiple_pages(urls)
    
    # Print results
    print("\nScraping Results:")
    print("=" * 40)
    for url, title in titles.items():
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 40)
    
    # Generate a random filename and save the results
    random_filename = generate_random_filename(".txt")
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles:\n")
        f.write("=" * 40 + "\n")
        for url, title in titles.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 40 + "\n")
    
    print(f"\nResults also saved to: {random_filename}")
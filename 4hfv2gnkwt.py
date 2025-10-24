#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script can be run directly to scrape titles from a list of URLs.
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urlparse


def scrape_page_title(url):
    """
    Scrape the title from a given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or None if not found
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    
    except requests.exceptions.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None


def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension.
    
    Args:
        extension (str): The file extension to use
        
    Returns:
        str: A random filename
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        if title:
            print(f"Title: {title}")
        else:
            print("Failed to get title")
        print("-" * 50)
    
    return results


if __name__ == "__main__":
    # Example URLs to scrape
    example_urls = [
        "https://httpbin.org/html",  # A test page with HTML
        "https://example.com",       # A simple example page
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_multiple_pages(example_urls)
    
    print("\nSummary of results:")
    for url, title in results.items():
        print(f"{url} -> {title}")
    
    # Generate a random filename and save results
    random_filename = generate_random_filename(".txt")
    with open(random_filename, 'w', encoding='utf-8') as f:
        for url, title in results.items():
            f.write(f"{url} -> {title}\n")
    
    print(f"\nResults saved to {random_filename}")
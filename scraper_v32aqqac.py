#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup.
This script demonstrates web scraping techniques with BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time
from urllib.parse import urljoin, urlparse


def scrape_page_title(url):
    """
    Scrape the title from a single webpage.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the webpage or None if not found
    """
    try:
        # Add headers to mimic a real browser request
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


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple webpages.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    
    for i, url in enumerate(urls, 1):
        print(f"Scraping {i}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results[url] = title
        
        # Be respectful and don't overwhelm the server
        time.sleep(1)
    
    return results


def save_results_to_file(results, filename="scraped_titles.txt"):
    """
    Save the scraping results to a text file.
    
    Args:
        results (dict): Dictionary of URLs and titles
        filename (str): Name of the output file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Web Page Title Scraper Results\n")
        f.write("=" * 40 + "\n\n")
        
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 40 + "\n")
    
    print(f"Results saved to {filename}")


def main():
    # Example URLs to scrape (you can modify this list)
    urls_to_scrape = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Starting web page title scraper...")
    print(f"Scraping {len(urls_to_scrape)} pages...\n")
    
    results = scrape_multiple_pages(urls_to_scrape)
    
    print("\nScraping completed! Results:")
    print("=" * 50)
    
    for url, title in results.items():
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Save results to a file
    save_results_to_file(results)
    
    return 0


if __name__ == "__main__":
    main()
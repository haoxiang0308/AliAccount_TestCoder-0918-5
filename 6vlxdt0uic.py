#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script uses BeautifulSoup to scrape page titles from URLs.
"""

import requests
from bs4 import BeautifulSoup
import csv
import time
import random
from urllib.parse import urljoin, urlparse


def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or None if not found
    """
    try:
        # Add headers to avoid being blocked by some websites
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
    Scrape titles from multiple URLs
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        if title:
            results.append((url, title))
        
        # Be respectful and add a small delay between requests
        if i < len(urls) - 1:  # Don't sleep after the last request
            time.sleep(random.uniform(1, 3))
    
    return results


def save_to_csv(data, filename='scraped_titles.csv'):
    """
    Save scraped data to a CSV file
    
    Args:
        data (list): List of tuples containing (url, title)
        filename (str): Output filename
    """
    with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(['URL', 'Title'])  # Header row
        writer.writerows(data)
    
    print(f"Data saved to {filename}")


def main():
    # Example URLs to scrape - replace these with the URLs you want to scrape
    urls_to_scrape = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',
        'https://httpbin.org/json',  # Will have no title
    ]
    
    print("Starting web scraping for page titles...")
    results = scrape_multiple_pages(urls_to_scrape)
    
    if results:
        print("\nScraping completed! Results:")
        for url, title in results:
            print(f"URL: {url}")
            print(f"Title: {title}\n")
        
        # Save results to CSV
        save_to_csv(results)
    else:
        print("No results were obtained from scraping.")


if __name__ == "__main__":
    main()
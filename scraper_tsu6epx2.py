#!/usr/bin/env python3
"""
Web Page Title Scraper

This script uses BeautifulSoup to scrape page titles from a list of URLs
and saves the results to a text file.
"""

import requests
from bs4 import BeautifulSoup
import time
import csv
from urllib.parse import urlparse


def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add http:// if no protocol is specified
        if not url.startswith(('http://', 'https://')):
            url = 'http://' + url
        
        # Make the request with a user agent to avoid being blocked
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"


def scrape_multiple_pages(urls, output_file="scraped_titles.txt"):
    """
    Scrape titles from multiple URLs and save to a file.
    
    Args:
        urls (list): List of URLs to scrape
        output_file (str): Name of the output file
    """
    results = []
    
    print(f"Starting to scrape {len(urls)} URLs...")
    
    for i, url in enumerate(urls, 1):
        print(f"Scraping ({i}/{len(urls)}): {url}")
        title = scrape_page_title(url)
        results.append((url, title))
        
        # Be respectful and don't overwhelm the servers
        time.sleep(1)
    
    # Write results to a text file
    with open(output_file, 'w', encoding='utf-8') as f:
        for url, title in results:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 80 + "\n")
    
    print(f"Scraping completed. Results saved to {output_file}")
    
    return results


def scrape_multiple_pages_csv(urls, output_file="scraped_titles.csv"):
    """
    Scrape titles from multiple URLs and save to a CSV file.
    
    Args:
        urls (list): List of URLs to scrape
        output_file (str): Name of the output CSV file
    """
    results = []
    
    print(f"Starting to scrape {len(urls)} URLs...")
    
    for i, url in enumerate(urls, 1):
        print(f"Scraping ({i}/{len(urls)}): {url}")
        title = scrape_page_title(url)
        results.append((url, title))
        
        # Be respectful and don't overwhelm the servers
        time.sleep(1)
    
    # Write results to a CSV file
    with open(output_file, 'w', newline='', encoding='utf-8') as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(['URL', 'Title'])  # Header row
        for url, title in results:
            writer.writerow([url, title])
    
    print(f"Scraping completed. Results saved to {output_file}")
    
    return results


if __name__ == "__main__":
    # Example URLs to scrape
    urls_to_scrape = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com",
        "https://www.stackoverflow.com"
    ]
    
    print("Web Page Title Scraper")
    print("=" * 30)
    
    # Scrape the example URLs
    results = scrape_multiple_pages_csv(urls_to_scrape, "page_titles.csv")
    
    # Print the results
    print("\nScraped Titles:")
    print("-" * 50)
    for url, title in results:
        print(f"{url}: {title}")
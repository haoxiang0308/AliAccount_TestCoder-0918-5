from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test_file():
    # Selenium test code
    selenium_code = '''from selenium import webdriver
import time

def run_selenium_test():
    # Initialize the web driver (make sure you have ChromeDriver installed)
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page load
        time.sleep(3)
        
        print("Successfully opened Google!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
    
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    run_selenium_test()
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    filepath = f"/workspace/{random_filename}"
    
    # Write the code to the randomly named file
    with open(filepath, 'w') as f:
        f.write(selenium_code)
    
    print(f"Selenium test saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    create_selenium_test_file()
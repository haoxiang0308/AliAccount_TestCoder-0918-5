import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
import time

def generate_random_filename():
    """Generate a random .py filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Setup Chrome options
chrome_options = Options()
chrome_options.add_argument("--headless")  # Run in background
chrome_options.add_argument("--no-sandbox")
chrome_options.add_argument("--disable-dev-shm-usage")
chrome_options.add_argument("--disable-gpu")
chrome_options.add_argument("--remote-debugging-port=9222")

# Initialize the driver with ChromeDriverManager
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service, options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for page to load
    time.sleep(2)
    
    # Verify we're on the Google page
    assert "Google" in driver.title
    
    print("Successfully opened Google!")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the Selenium test code as a string
    selenium_code = '''import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

# Setup Chrome options
chrome_options = Options()
chrome_options.add_argument("--headless")
chrome_options.add_argument("--no-sandbox")
chrome_options.add_argument("--disable-dev-shm-usage")
chrome_options.add_argument("--disable-gpu")
chrome_options.add_argument("--remote-debugging-port=9222")

# Initialize the driver with ChromeDriverManager
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service, options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for page to load
    time.sleep(2)
    
    # Verify we're on the Google page
    assert "Google" in driver.title
    
    print("Successfully opened Google!")
    
finally:
    # Close the browser
    driver.quit()
'''
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(selenium_code)
    
    print(f"Selenium test saved to: {random_filename}")
    
finally:
    # Close the browser
    driver.quit()
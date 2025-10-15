import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_selenium_test_file():
    """Create a Selenium test file with random name"""
    # The content of the script to save
    script_content = '''import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
from webdriver_manager.drivers.chrome import ChromeType

# Set up Chrome options
chrome_options = Options()
chrome_options.add_argument("--headless")
chrome_options.add_argument("--no-sandbox")
chrome_options.add_argument("--disable-dev-shm-usage")

# Initialize the Chrome driver with ChromeDriverManager for Chromium
service = Service(ChromeDriverManager(chrome_type=ChromeType.CHROMIUM).install())
driver = webdriver.Chrome(service=service, options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait a bit to ensure page loads
    time.sleep(2)
    
    # Verify we're on the Google page by checking the title
    assert "Google" in driver.title
    print("Successfully opened Google!")
    
    # Keep the browser open for a few seconds to see the result (optional)
    time.sleep(3)
    
finally:
    # Close the browser
    driver.quit()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Selenium test saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_selenium_test_file()
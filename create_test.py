import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

# The test content
test_content = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

driver = webdriver.Chrome()
driver.get("https://www.google.com")
time.sleep(2)  # Let the page load for a moment
print("Title of the page is:", driver.title)
driver.quit()
'''

# Generate a random filename
filename = generate_random_filename()

# Write the test content to the randomly named file
with open(filename, 'w') as f:
    f.write(test_content)

print(f"Selenium test saved to {filename}")
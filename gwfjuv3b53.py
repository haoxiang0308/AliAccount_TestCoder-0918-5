from selenium import webdriver
from selenium.webdriver.common.by import By
import time

driver = webdriver.Chrome()
driver.get("https://www.google.com")
time.sleep(2)  # Let the page load for a moment
print("Title of the page is:", driver.title)
driver.quit()

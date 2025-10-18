import cv2
import numpy as np
import random
import string

def load_display_save_image():
    """
    Function to load an image, display information about it, and save it to a randomly named file
    """
    # Load an image from file
    image = cv2.imread('test_image.jpg')
    
    if image is None:
        print("Error: Could not load image. Please make sure 'test_image.jpg' exists.")
        return
    
    # Print information about the loaded image (instead of displaying in a GUI)
    height, width, channels = image.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}, Channels: {channels}")
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_filename}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save image.")

if __name__ == "__main__":
    load_display_save_image()
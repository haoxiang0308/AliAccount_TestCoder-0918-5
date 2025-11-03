import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .png extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.png"

# Load an image from file
image_path = 'test_image.png'
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    print(f"Image loaded successfully with shape: {image.shape}")

    # Since we're in a headless environment, skip displaying the image
    print("Skipping image display (headless environment)")
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename()
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print(f"Failed to save image as: {random_filename}")

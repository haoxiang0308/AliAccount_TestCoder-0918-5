import cv2
import numpy as np
import random
import string

def load_display_and_save_image():
    # Load an image from file
    image = cv2.imread('test_image.jpg')
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Print that we've loaded the image successfully
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # In a headless environment, we'll skip the display and just save the random file
    print("Skipping image display (running in headless environment)...")
    
    # Generate a random filename with .py extension
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Save the original script content to the randomly named .py file
    script_content = '''import cv2
import numpy as np

# Load an image from file
image = cv2.imread('test_image.jpg')

if image is not None:
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    
    # Close the window
    cv2.destroyAllWindows()
    
    print("Image was displayed and window closed.")
else:
    print("Error: Could not load image.")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    load_display_and_save_image()
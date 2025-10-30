import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image for demonstration (since we don't know if a specific image exists)
    # In a real scenario, you would load an existing image with cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red values (BGR format)
    
    # Draw a simple shape to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Skip display in headless environment
    print("Creating and saving image (skipping display in headless environment)...")
    
    # Note: In a non-headless environment, you would use the code below:
    # cv2.imshow('Sample Image', sample_image)
    # print("Displaying image. Press any key to continue...")
    # cv2.waitKey(0)
    # cv2.destroyAllWindows()
    
    # Save the image to a randomly named .py file
    random_filename = generate_random_filename()
    
    # Write the OpenCV code to the random .py file
    script_content = '''import cv2
import numpy as np

# Load and display the saved image
image = cv2.imread('sample_output.jpg')
if image is not None:
    cv2.imshow('Loaded Image', image)
    print("Displaying loaded image. Press any key to close...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
else:
    print("Could not load image")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created random .py file: {random_filename}")
    
    # Also save the image as a .jpg file for the random script to load
    cv2.imwrite('sample_output.jpg', sample_image)
    print("Saved sample image as 'sample_output.jpg'")

if __name__ == "__main__":
    main()
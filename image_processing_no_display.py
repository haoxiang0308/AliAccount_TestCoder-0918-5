import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 50]  # Fill with a blue color
    
    # Draw something to make the image more interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(image, 'OpenCV Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image to a file (since we can't display it in this environment)
    cv2.imwrite('sample_output.jpg', image)
    print("Image created and saved as sample_output.jpg")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content for the randomly named .py file
    script_content = '''import cv2
import numpy as np

# Load an image
image = cv2.imread('sample_image.jpg')  # Replace with your image path

if image is not None:
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Save the image to a new file
    cv2.imwrite('output_image.jpg', image)
    print(f"Image processed and saved as output_image.jpg")
else:
    print("Could not load image. Please check the file path.")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()
import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Create a sample image for demonstration (since we don't have a specific image to load)
    # In a real scenario, you would load an actual image file
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("Created sample image...")
    
    # Check for headless environment before attempting to display
    import os
    if os.environ.get('DISPLAY'):
        # Display is available
        print("Display is available. Showing image...")
        cv2.imshow('Sample Image', sample_image)
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()
    else:
        print("Running in headless environment, skipping image display...")
        print("Image was created but not displayed due to headless environment.")
    
    # Save the image to a randomly named .py file
    # Note: This is unusual - typically images are saved as .jpg, .png, etc.
    # But following the requirement to save to a .py file
    random_filename = generate_random_filename()
    
    # Create content for the .py file that includes the image data
    file_content = f'''# Randomly generated file containing image data
# Generated on {datetime.now()}

import cv2
import numpy as np

# Sample image data
sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
sample_image[:] = [255, 100, 0]  # Blue color background
cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
cv2.putText(sample_image, 'Sample Image', (70, 150), 
            cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)

# Display the image
cv2.imshow('Image from {random_filename}', sample_image)
cv2.waitKey(0)
cv2.destroyAllWindows()

print("This is the content of {random_filename}")
'''
    
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    print(f"Created randomly named file: {random_filename}")
    print("File content:")
    print(file_content)

if __name__ == "__main__":
    main()
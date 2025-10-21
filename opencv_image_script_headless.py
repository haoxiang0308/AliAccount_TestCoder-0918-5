import cv2
import numpy as np
import os
import sys
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color background
    
    # Draw some text on the image
    cv2.putText(sample_image, 'Sample Image', (50, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Try to display the image, but handle the case where display is not available
    try:
        cv2.imshow('Sample Image', sample_image)
        print("Displaying image. Press any key in the image window to continue...")
        
        # Wait for a key press
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Could not display image (this may be because no display is available): {e}")
        print("Continuing with the rest of the script...")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    script_content = '''import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color background
    
    # Draw some text on the image
    cv2.putText(sample_image, 'Sample Image', (50, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Try to display the image, but handle the case where display is not available
    try:
        cv2.imshow('Sample Image', sample_image)
        print("Displaying image. Press any key in the image window to continue...")
        
        # Wait for a key press
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Could not display image (this may be because no display is available): {e}")
        print("Continuing with the rest of the script...")

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()
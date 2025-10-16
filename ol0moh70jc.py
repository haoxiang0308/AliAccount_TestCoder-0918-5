import cv2
import numpy as np
import os
import random
import string
import sys

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image (using a placeholder - you'll need to specify the actual image path)
    # For demonstration, we'll create a simple synthetic image if no image exists
    image_path = "sample_image.jpg"  # You can replace this with your actual image path
    
    # Create a sample image if the file doesn't exist
    if not os.path.exists(image_path):
        print(f"Image file {image_path} not found. Creating a sample image...")
        # Create a sample image with OpenCV
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(image_path, sample_img)
        img = sample_img
    else:
        img = cv2.imread(image_path)
    
    if img is None:
        print("Error: Could not load image")
        return
    
    print(f"Image shape: {img.shape}")
    
    # Check if we're in a headless environment before trying to display
    try:
        display = os.environ.get('DISPLAY')
        if display:
            # Display the image
            cv2.imshow('Image', img)
            
            # Wait for a key press and then close the window
            print("Press any key on the image window to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        else:
            print("No display available, skipping image display")
    except cv2.error:
        print("Could not display image (possibly running in headless environment)")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to {random_filename}")

if __name__ == "__main__":
    main()
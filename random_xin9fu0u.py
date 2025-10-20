import cv2
import numpy as np
import os
import random
import string

def load_display_save_image(image_path=None):
    """
    Load an image, display it, and save it with a random filename.
    If no image is provided, creates a sample image.
    """
    # If no image path is provided, create a sample image
    if image_path is None or not os.path.exists(image_path):
        print("No image provided or image not found. Creating a sample image...")
        # Create a sample image (300x300 with a rectangle and text)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue background
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)  # Green rectangle
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        # Load the image from the provided path
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    
    # Display the image
    cv2.imshow('Image', img)
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Failed to save image")

if __name__ == "__main__":
    # You can pass an image path as an argument, or it will create a sample image
    import sys
    image_path = sys.argv[1] if len(sys.argv) > 1 else None
    load_display_save_image(image_path)
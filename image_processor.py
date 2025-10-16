import cv2
import numpy as np
import os
import sys
from datetime import datetime

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it, and save a copy with a random name
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for saving
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S_%f")
    random_filename = f"output_image_{timestamp}.png"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python script.py <image_path>")
        print("For demonstration, creating a sample image...")
        
        # Create a sample image if no image path is provided
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        
        # Draw some shapes
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
        cv2.putText(sample_img, 'Sample Image', (70, 270), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        
        # Generate a random filename for the sample
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S_%f")
        sample_filename = f"sample_image_{timestamp}.png"
        
        # Save the sample image
        cv2.imwrite(sample_filename, sample_img)
        print(f"Sample image created: {sample_filename}")
        
        # Display the sample image
        cv2.imshow('Sample Image', sample_img)
        print("Press any key to close the image window...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        
        # Save again with a new random name
        timestamp2 = datetime.now().strftime("%Y%m%d_%H%M%S_%f")
        random_filename = f"output_image_{timestamp2}.png"
        cv2.imwrite(random_filename, sample_img)
        print(f"Sample image saved as: {random_filename}")
    else:
        # Load and process the provided image
        image_path = sys.argv[1]
        load_and_display_image(image_path)
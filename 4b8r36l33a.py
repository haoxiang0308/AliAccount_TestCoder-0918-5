import cv2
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

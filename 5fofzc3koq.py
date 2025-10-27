import cv2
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

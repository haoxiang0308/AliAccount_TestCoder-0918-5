import cv2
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

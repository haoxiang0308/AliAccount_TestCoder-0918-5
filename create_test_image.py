import cv2
import numpy as np

# Create a simple test image (red square on white background)
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 255, 255]  # White background
img[50:250, 50:250] = [0, 0, 255]  # Red square

# Save the test image
cv2.imwrite('test_image.png', img)
print("Test image created successfully!")
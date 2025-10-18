import cv2
import numpy as np

# Create a sample image with OpenCV
# Create a 300x300 RGB image with a colored rectangle
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[50:250, 50:250] = [0, 255, 0]  # Green rectangle
cv2.putText(img, 'Test Image', (80, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the image
cv2.imwrite('test_image.jpg', img)
print("Test image created successfully!")
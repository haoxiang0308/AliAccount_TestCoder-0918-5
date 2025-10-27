import cv2
import numpy as np

# Create a simple test image
img = np.zeros((300, 300, 3), dtype=np.uint8)
# Draw some shapes to make the image recognizable
cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
cv2.circle(img, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
cv2.putText(img, 'TEST', (100, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)

# Save the test image
cv2.imwrite('test_image.jpg', img)
print("Test image created: test_image.jpg")
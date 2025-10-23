import cv2
import numpy as np
import random
import string
import os

# Create a blank image with OpenCV
image = np.zeros((300, 300, 3), dtype=np.uint8)
# Fill with a color (blue in BGR format)
image[:] = [255, 0, 0]  # Blue background

# Draw a circle to make the image more interesting
cv2.circle(image, (150, 150), 50, (0, 255, 0), -1)  # Green circle

# Check if we're in a headless environment before trying to display
import os
if os.environ.get('DISPLAY'):
    # Try to display the image, but handle the case where display is not available
    try:
        cv2.imshow('Generated Image', image)
        print("Press any key in the image window to close it...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        print("Image displayed successfully")
    except cv2.error as e:
        print(f"Could not display image: {e}")
else:
    print("Running in headless environment, skipping image display")
    print("Image was created successfully in memory")

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
random_filename = f"{random_name}.py"

# Save this script to the randomly named file
with open(__file__, 'r') as original_file:
    script_content = original_file.read()

with open(random_filename, 'w') as new_file:
    new_file.write(script_content)

print(f"Script has been saved to {random_filename}")
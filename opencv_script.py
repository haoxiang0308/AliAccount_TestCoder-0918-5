import cv2
import numpy as np
import os

# Load an image from the workspace directory. Using a placeholder name 'example.jpg'.
# You will need to replace this with the path to your actual image file.
image_path = 'example.jpg'
if os.path.exists(image_path):
    image = cv2.imread(image_path)

    if image is not None:
        # Display the image in a window named 'Image'
        cv2.imshow('Image', image)
        
        # Wait for a key press and close the window
        cv2.waitKey(0)
        cv2.destroyAllWindows()

        # Save the loaded image to a new file with a random name
        # The random name is generated using numpy's random integer function
        random_filename = f"random_output_{np.random.randint(10000, 99999)}.jpg"
        cv2.imwrite(random_filename, image)
        print(f"Image saved as {random_filename}")
    else:
        print(f"Error: Could not load image from {image_path}. It might be a corrupted file or an unsupported format.")
else:
    print(f"Error: Image file {image_path} does not exist in the current directory.")
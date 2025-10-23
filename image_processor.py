import cv2
import numpy as np
import os
import sys
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_display_save_image(image_path):
    """
    Load an image, display it (if possible in the environment), and save this script with a random name.
    
    Args:
        image_path (str): Path to the input image
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Check if running in a headless environment and skip display if so
    import os
    if os.getenv('DISPLAY') is None:
        print("Running in headless environment, skipping image display...")
    else:
        try:
            cv2.imshow('Loaded Image', image)
            print("Displaying image. Press any key in the image window to continue...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the image window
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Image processing continues without display...")
    
    # Generate a random filename for this script
    random_script_name = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Write the script content to the new file with random name
    with open(random_script_name, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved with random name: {random_script_name}")

if __name__ == "__main__":
    # For demonstration purposes, we'll create a simple test image if one isn't provided
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image
        sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_image[:] = [255, 100, 50]  # Blue channel: 255, Green: 100, Red: 50
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 5)
        cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
        cv2.imwrite(test_image_path, sample_image)
        print(f"Created test image: {test_image_path}")
    
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
    else:
        image_path = test_image_path
    
    load_display_save_image(image_path)
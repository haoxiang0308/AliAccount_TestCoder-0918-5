import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def load_display_save_image(image_path):
    """Load an image, display it if possible, and save it with a random name."""
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Check if we're in a headless environment before attempting to display
    import os
    if os.environ.get('DISPLAY') is None:
        print("Running in headless environment, skipping image display")
    else:
        try:
            cv2.imshow('Loaded Image', image)
            print("Displaying image. Press any key to continue...")
            cv2.waitKey(1)  # Brief wait to allow GUI to initialize
            cv2.destroyAllWindows()  # Close the display window immediately
            print("Image displayed successfully (if display is available)")
        except cv2.error as e:
            print(f"Could not display image (likely running in headless environment): {e}")
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename('.jpg')
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save the image")

# Example usage
if __name__ == "__main__":
    # Since we need an image to process, let's create a simple test image first
    # In a real scenario, you would have an existing image to load
    
    # Create a sample image (a simple colored rectangle)
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue=255, Green=100, Red=50
    
    # Draw a rectangle
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    
    # Draw some text
    cv2.putText(sample_image, 'Sample Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Save the sample image to use as input
    input_image_path = "sample_input.jpg"
    cv2.imwrite(input_image_path, sample_image)
    
    # Now process the image (load, display, save with random name)
    load_display_save_image(input_image_path)
    
    print("Script completed successfully!")
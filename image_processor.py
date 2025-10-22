import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image to work with (since we don't know if user has one)
    # In a real scenario, you would load an existing image with cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Sample Image', sample_image)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image as a randomly named .py file (this is unusual but per requirements)
    random_filename = generate_random_filename()
    
    # Write the OpenCV code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import cv2
import numpy as np

# This is an image processing script with a randomly generated name

def load_and_display_image(image_path=None):
    if image_path:
        # Load image from file
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    else:
        # Create a sample image if no path provided
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 50]  # Blue color background
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image to a file
    output_path = "output_image.png"
    cv2.imwrite(output_path, img)
    print(f"Image saved as {output_path}")

if __name__ == "__main__":
    load_and_display_image()
''')
    
    print(f"Created OpenCV script with random name: {random_filename}")

if __name__ == "__main__":
    main()
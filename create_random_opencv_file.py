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
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write an OpenCV script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import cv2
import numpy as np

def load_display_and_save_image(image_path=None):
    # Create a sample image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Blue color background
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # In a headless environment, we'll skip displaying the image
    # but would normally use: cv2.imshow('Image', img)
    # cv2.waitKey(0)
    # cv2.destroyAllWindows()
    
    print("Image created in memory")
    
    # Save the image to a file
    output_path = "output_image.png"
    cv2.imwrite(output_path, img)
    print(f"Image saved as {output_path}")

if __name__ == "__main__":
    load_display_and_save_image()
''')
    
    print(f"Created OpenCV script with random name: {random_filename}")
    return random_filename

if __name__ == "__main__":
    main()
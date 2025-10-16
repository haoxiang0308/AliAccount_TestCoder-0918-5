import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".png"):
    """Generate a random filename with the given extension"""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image
    img = np.zeros((400, 400, 3), dtype=np.uint8)
    
    # Fill with a random color
    img[:] = [random.randint(0, 255), random.randint(0, 255), random.randint(0, 255)]
    
    # Draw some shapes with random colors
    cv2.rectangle(img, (50, 50), (350, 350), [random.randint(0, 255) for _ in range(3)], 5)
    cv2.circle(img, (200, 200), 100, [random.randint(0, 255) for _ in range(3)], -1)
    cv2.putText(img, 'OpenCV Image', (100, 370), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Check if we're in a headless environment before trying to display
    import os
    if os.getenv('DISPLAY'):
        # Display the image (only if display is available)
        cv2.imshow('Random Image', img)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    else:
        print("Running in headless environment - skipping image display")
    
    # Save the image with a randomly generated filename
    random_filename = generate_random_filename(".png")
    cv2.imwrite(random_filename, img)
    print(f"Image saved as: {random_filename}")

if __name__ == "__main__":
    main()
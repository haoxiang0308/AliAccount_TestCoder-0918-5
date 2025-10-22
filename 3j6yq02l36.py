import cv2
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

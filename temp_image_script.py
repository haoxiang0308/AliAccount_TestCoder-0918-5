import cv2
import numpy as np

def process_image():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue=255, Green=100, Red=50
    
    # Draw a rectangle
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    
    # Draw some text
    cv2.putText(sample_image, 'Sample Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    # Save the sample image
    cv2.imwrite("sample.jpg", sample_image)
    
    # Load the image
    image = cv2.imread("sample.jpg")
    
    if image is not None:
        print("Image loaded successfully")
        
        # Try to display the image if in a GUI environment
        import os
        if os.environ.get('DISPLAY'):
            try:
                cv2.imshow('Loaded Image', image)
                cv2.waitKey(0)
                cv2.destroyAllWindows()
            except:
                print("Could not display image (running in headless environment)")
        else:
            print("Running in headless environment, skipping display")
        
        # Save image with a new name
        cv2.imwrite("processed_sample.jpg", image)
        print("Image processed and saved")
    else:
        print("Error loading image")

if __name__ == "__main__":
    process_image()

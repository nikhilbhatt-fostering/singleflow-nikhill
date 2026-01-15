import cv2
import numpy as np
import easyocr
import sys
import re
import os

# Base path for debug and output
# BASE_DIR = "/home/user/Upsc/"

def remove_red_line(img):
    hsv = cv2.cvtColor(img, cv2.COLOR_BGR2HSV)

    # Two red ranges in HSV
    lower_red1 = np.array([0, 70, 50])
    upper_red1 = np.array([10, 255, 255])
    lower_red2 = np.array([160, 70, 50])
    upper_red2 = np.array([180, 255, 255])

    mask1 = cv2.inRange(hsv, lower_red1, upper_red1)
    mask2 = cv2.inRange(hsv, lower_red2, upper_red2)
    full_mask = cv2.bitwise_or(mask1, mask2)

    inpainted = cv2.inpaint(img, full_mask, 3, cv2.INPAINT_TELEA)
    cv2.imwrite(f"debug_removed_redline.png", inpainted)
    return inpainted

def preprocess_image(image_path, variant=1):
    img = cv2.imread(image_path)
    if img is None:
        print(f"[ERROR] Image not found: {image_path}")
        return ""

    img = remove_red_line(img)
    gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)

    # Resize to improve OCR accuracy
    gray = cv2.resize(gray, None, fx=2, fy=2, interpolation=cv2.INTER_LINEAR)

    clahe = cv2.createCLAHE(clipLimit=2.0, tileGridSize=(8, 8))
    enhanced = clahe.apply(gray)

    if variant == 1:
        _, thresh = cv2.threshold(enhanced, 0, 255, cv2.THRESH_BINARY_INV + cv2.THRESH_OTSU)
    elif variant == 2:
        _, thresh = cv2.threshold(enhanced, 120, 255, cv2.THRESH_BINARY_INV)
    elif variant == 3:
        blurred = cv2.GaussianBlur(enhanced, (5, 5), 0)
        _, thresh = cv2.threshold(blurred, 0, 255, cv2.THRESH_BINARY_INV + cv2.THRESH_OTSU)
    else:  # variant == 4
        _, thresh = cv2.threshold(enhanced, 0, 255, cv2.THRESH_BINARY + cv2.THRESH_OTSU)

    kernel = np.ones((2, 2), np.uint8)
    cleaned = cv2.morphologyEx(thresh, cv2.MORPH_OPEN, kernel)

    output_path = f"preprocessed_variant{variant}.png"
    cv2.imwrite(output_path, cleaned)
    return output_path

def solve_captcha(image_path=f"captcha_image.png"):
    output_file = f"output.txt"
    if os.path.exists(output_file):
        os.remove(output_file)

    reader = easyocr.Reader(['en'], gpu=False)
    final_text = ""

    for variant in range(1, 5):  # Try 4 preprocessing variants
        processed = preprocess_image(image_path, variant)
        if not processed or not os.path.exists(processed):
            continue

        result = reader.readtext(processed, detail=0, allowlist='abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789')
        print(f"[Variant {variant}] OCR result:", result)

        if result:
            text = ''.join(result).replace(' ', '').lower()
            filtered = re.findall(r'[a-z0-9]{4,6}', text)
            if filtered:
                final_text = filtered[0]
                print("Final Captcha:", final_text)
                break  # Stop on first successful result

    with open(output_file, 'w') as f:
        f.write(final_text)
    if not final_text:
        print("[ERROR] Failed to solve CAPTCHA in 4 tries.")

if __name__ == '__main__':
    img = sys.argv[1] if len(sys.argv) > 1 else f"captcha_image.png"
    solve_captcha(img)


# Low-Light Image Enhancement Using a Pretrained Deep Learning Model

## 1. Project Overview

The objective of this project is to improve the visibility of a dark image using a pretrained deep learning model.

The project uses MATLAB and a pretrained network based on the "Learning to See in the Dark" example.

The input image is `Example_03.png`, which contains a dark scene with very low visibility.

## 2. Project Files

```text
Image-Enhancement/
│
├── low_light_enhancement.m
├── Example_03.png
├── enhanced_result.png
└── README.md
```

- `low_light_enhancement.m` – MATLAB source code.
- `Example_03.png` – Original dark input image.
- `enhanced_result.png` – Enhanced output image.
- `README.md` – Project description and results.

## 3. Methodology

The image enhancement process contains the following steps:

1. **Load the pretrained model:** MATLAB downloads and loads the pretrained network if it is not already available.
2. **Read the input image:** The program loads `Example_03.png`.
3. **Resize the image:** The image is resized to 512 × 512 pixels.
4. **Prepare the input:** The image is converted to grayscale and copied into four channels to create a simplified input for the network.
5. **Run the network:** The pretrained model processes the input image.
6. **Display the results:** MATLAB displays the original image, low-light input and enhanced image.
7. **Save the result:** The enhanced image is saved as `enhanced_result.png`.

## 4. Improvement Made

The original example used a normal image and artificially reduced its brightness to simulate low-light conditions.

I modified the code to use my own dark image, `Example_03.png`.

I also removed the additional brightness reduction and artificial noise generation because the input image was already dark.

This allowed me to test the enhancement process using a real low-light image.

## 5. Results and Observations

The original image had very low brightness, and many details were difficult to see.

After processing, the enhanced image showed more visible details and improved brightness.

The output made the objects and surrounding areas easier to observe.

The result demonstrates how a pretrained deep learning model can help improve low-light image visibility.

## 6. Limitations

This experiment uses a simplified four-channel grayscale input instead of the original camera RAW Bayer data.

Therefore, the input does not fully match the data format used by the original network.

The enhanced result may contain noise, colour changes or lost details. The output quality also depends on the input image and the pretrained model.

## 7. Software and Requirements

- MATLAB
- Deep Learning Toolbox
- Image Processing Toolbox
- Internet connection for the initial model download

## 8. How to Run

1. Download or clone this GitHub repository.
2. Open MATLAB.
3. Set the current folder to the project folder.
4. Make sure `Example_03.png` is in the same folder as the MATLAB script.
5. Open `low_light_enhancement.m`.
6. Run the script.
7. Check the displayed images and the generated `enhanced_result.png`.

The pretrained model is downloaded automatically if it is not already available in the temporary folder.

## 9. AI Usage

**Tool used:** ChatGPT

**How I used it:** I used AI assistance to understand the MATLAB code, prepare the image-processing workflow, and write the project documentation.

**What I verified or changed:** I ran the MATLAB script, checked the displayed results, verified that the enhanced image was saved, and used my own dark input image.

## 10. Conclusion

This project demonstrates a simple low-light image enhancement pipeline using a pretrained deep learning model.

The experiment showed that deep learning can improve the visibility of dark images. However, the simplified input preparation is a limitation and does not reproduce the original RAW image-processing pipeline.

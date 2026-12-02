
%% Low-Light Image Enhancement
% Using a pretrained "Learning to See in the Dark" network
% Input: Example_03.png

clear;
clc;
close all;

%% 1. Download pretrained network

dataDir = fullfile(tempdir, "Sony2025");

if ~exist(dataDir, "dir")
    mkdir(dataDir);
end

modelFile = fullfile(dataDir, ...
    "trainedLowLightCameraPipelineNet.mat");

if ~isfile(modelFile)

    fprintf("Downloading pretrained model...\n");

    modelURL = ...
        "https://ssd.mathworks.com/supportfiles/" + ...
        "vision/data/trainedLowLightCameraPipelineDlnetwork.zip";

    zipFile = fullfile(dataDir, ...
        "trainedLowLightCameraPipelineDlnetwork.zip");

    websave(zipFile, modelURL);
    unzip(zipFile, dataDir);

    fprintf("Download completed.\n");
end

%% 2. Load pretrained network

if ~isfile(modelFile)
    error("Model file was not found after extraction.");
end

load(modelFile, "netTrained");

fprintf("Pretrained network loaded.\n");

%% 3. Read your own dark image

imageFile = "Example_03.png";

if ~isfile(imageFile)
    error("Example_03.png not found. Put it in the current folder.");
end

I = imread(imageFile);

% Remove alpha channel if the image has four channels
if size(I,3) == 4
    I = I(:,:,1:3);
end

% Convert grayscale image to RGB if necessary
if size(I,3) == 1
    I = repmat(I,1,1,3);
end

% Resize and convert to single precision
I = im2single(imresize(I,[512 512]));

%% 4. Prepare the low-light image

% The uploaded image is already dark.
% Do not reduce its brightness again.

I_dark_noisy = I;

%% 5. Create four-channel fake RAW input

I_gray = rgb2gray(I_dark_noisy);

rawFake = repmat(I_gray,1,1,4);

%% 6. Convert to dlarray

input = dlarray(rawFake,"SSCB");

if canUseGPU
    input = gpuArray(input);
end

%% 7. Run pretrained network

fprintf("Enhancing low-light image...\n");

out = predict(netTrained,input);

%% 8. Convert network output to image

out = gather(extractdata(out));
out = squeeze(out);

out = min(max(out,0),1);
out = im2uint8(out);

%% 9. Display comparison

figure("Name","Low-Light Image Enhancement", ...
       "Color","white");

subplot(1,3,1);
imshow(I);
title("Original Image");

subplot(1,3,2);
imshow(I_dark_noisy);
title("Low-Light Input");

subplot(1,3,3);
imshow(out);
title("Enhanced Image");

%% 10. Save enhanced image

imwrite(out,"enhanced_result.png");

fprintf("\nEnhanced image saved as enhanced_result.png\n");
fprintf("Processing completed successfully.\n");

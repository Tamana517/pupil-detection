# Ocular Biometric Pipeline: Pupil Localization and Analysis

**A MATLAB-based multi-stage computer vision system for accurate pupil detection and biometric feature extraction.**

---

## 📌 Project Overview

This system implements a multi-stage Computer Vision pipeline to detect and localize human pupils. The project explores the transition from classical object detection to precise biometric feature extraction using MATLAB.

It provides two specialized modules:

- **Static Image Tester:** Robust analysis for uploaded high-resolution imagery.
- **High-Accuracy Snapshot:** A live webcam integration utilizing advanced morphological filtering for real-time precision.

---

## 🛠️ Technical Workflow

The system follows a hierarchical detection architecture:

**Stage 1: Facial Detection**  
Implemented using the Viola-Jones algorithm via `vision.CascadeObjectDetector`.

**Stage 2: ROI Extraction**  
Automatically crops the facial region to localize an EyePairBig bounding box, significantly reducing the search space.

**Stage 3: Image Enhancement**

- **CLAHE:** Applied Contrast Limited Adaptive Histogram Equalization (`adapthisteq`) to distinguish the iris from the pupil.
- **Morphological Opening:** Used a disk-shaped structuring element (`imopen`) to remove noise artifacts like eyelashes.

**Stage 4: Feature Extraction**  
Utilizes the Circular Hough Transform (CHT). The webcam module specifically uses the PhaseCode method for sub-pixel centering accuracy.

---

## 🚀 Getting Started

### Prerequisites

- MATLAB (R2021a or later recommended)
- Image Processing Toolbox
- Computer Vision Toolbox
- MATLAB Support Package for USB Webcams

### Usage

**Static Analysis**  
Run `PupilDetection_Static.m`. It reads `k1.jpg` or prompts for a file upload.

**Live Snapshot**  
Run `PupilDetection_Webcam.m`. The script initializes the hardware, captures a frame, and releases the camera immediately.

---

## 🎯 Applications

- Biometric Authentication Systems
- Driver Drowsiness Detection
- Medical Ophthalmic Analysis
- Human-Computer Interaction

---

## 🔬 Future Research & Optimizations

Areas identified for research-level optimization:

- **Spatial Aliasing:** Investigating the use of Bicubic Interpolation during the ROI cropping phase to mitigate pixelation in low-resolution inputs.
- **Spectral Robustness:** Exploring Near-Infrared (NIR) thresholding to improve detection for dark-pigmented irises.
- **Temporal Smoothing:** Planning to implement Kalman Filtering for video-based tracking.

---

## 📜 License

This project is released under the MIT License. See the LICENSE file for details.

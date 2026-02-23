%% HIGH-ACCURACY PUPIL SNAPSHOT
% Setup detectors
faceDetector = vision.CascadeObjectDetector();
eyeDetector  = vision.CascadeObjectDetector('EyePairBig');

% 1. CAPTURE AND IMMEDIATELY RELEASE
try
    cam = webcam();
    pause(1.5); % Crucial: Gives the camera time to adjust light/focus
    img = snapshot(cam);
    clear cam; % HARDWARE OFF: The light turns off now
    fprintf('Hardware released. Analyzing frame...\n');
catch
    error('Webcam failed. Please check connection.');
end

% 2. DETECTION PIPELINE
bbox = step(faceDetector, img);
if ~isempty(bbox)
    faceImage = imcrop(img, bbox(1,:));
    eyeBbox = step(eyeDetector, faceImage);
    
    if ~isempty(eyeBbox)
        eyeImage = imcrop(faceImage, eyeBbox(1,:));
        
        % --- THE ACCURACY FIXES ---
        grayEye = rgb2gray(eyeImage);
        
        % Fix 1: Adaptive Histogram Equalization (CLAHE)
        % This makes the pupil stand out from the iris significantly
        grayEye = adapthisteq(grayEye, 'ClipLimit', 0.02, 'Distribution', 'rayleigh');
        
        % Fix 2: Morphological Opening
        % Removes small dark noise (eyelashes) so only the pupil remains
        grayEye = imopen(grayEye, strel('disk', 2));
        
        % Fix 3: High-Sensitivity Circle Search
        % We use 'PhaseCode' which is much more precise than 'TwoStage'
        [centers, radii] = imfindcircles(grayEye, [10 30], ...
            'ObjectPolarity', 'dark', ...
            'Sensitivity', 0.97, ...
            'Method', 'PhaseCode', ...
            'EdgeThreshold', 0.05);

        % 3. VISUALIZE RESULT
        figure('Name', 'Precision Analysis');
        imshow(eyeImage); hold on;
        
        if ~isempty(centers)
            % Draw the top 2 most circular objects (the eyes)
            numTargets = min(2, size(centers,1));
            viscircles(centers(1:numTargets,:), radii(1:numTargets), 'EdgeColor', 'b', 'LineWidth', 1.5);
            plot(centers(1:numTargets,1), centers(1:numTargets,2), 'r+', 'MarkerSize', 20, 'LineWidth', 2);
            title('High-Precision Detection Successful');
        else
            title('Detection failed: Try better lighting');
        end
        hold off;
    else
        imshow(img); title('Error: Could not localize eye region');
    end
else
    imshow(img); title('Error: No face detected');
end
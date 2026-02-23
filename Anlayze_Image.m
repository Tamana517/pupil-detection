%% STATIC IMAGE TESTER
% 1. Setup
faceDetector = vision.CascadeObjectDetector();
eyeDetector  = vision.CascadeObjectDetector('EyePairBig');

% 2. Upload/Load Image
% Change 'my_eye.jpg' to any photo you have saved
imagePath = 'k1.jpg'; 

if exist(imagePath, 'file')
    img = imread(imagePath);
    fprintf('Image %s loaded successfully.\n', imagePath);
else
    % This opens a window to let you pick a file if the name is wrong
    [file, path] = uigetfile({'*.jpg;*.png;*.bmp;*.webp', 'All Image Files'});
    if isequal(file,0), return; end
    img = imread(fullfile(path, file));
end

% 3. Detection Pipeline
bbox = step(faceDetector, img);
if ~isempty(bbox)
    faceImage = imcrop(img, bbox(1,:));
    eyeBbox = step(eyeDetector, faceImage);
    
    if ~isempty(eyeBbox)
        eyeImage = imcrop(faceImage, eyeBbox(1,:));
        grayEye = rgb2gray(eyeImage);
        
        % Accuracy Boost for Static Photos
        grayEye = adapthisteq(grayEye); 
        
        [centers, radii] = imfindcircles(grayEye, [5 40], ...
            'ObjectPolarity', 'dark', 'Sensitivity', 0.96);
        
        % 4. Final Display
        figure('Name', 'Image Analysis Result');
        imshow(eyeImage); hold on;
        if ~isempty(centers)
            viscircles(centers, radii, 'EdgeColor', 'b', 'LineWidth', 2);
            plot(centers(:,1), centers(:,2), 'r+', 'MarkerSize', 20, 'LineWidth', 2);
            title(['Found ', num2str(length(radii)), ' Pupil(s)']);
        else
            title('No pupils found. Try a clearer image.');
        end
        hold off;
    else
        msgbox('Eyes not found in this image.');
    end
else
    msgbox('No face detected in this image.');
end
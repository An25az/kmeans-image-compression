%% SDSU Machine Learning Course (CompE510/EE600/CompE596)
%% Programming Assignment:  K-Means Clustering 
%
%  Instructions
%  ------------
% 
%  Dataset comes from: 
%   https://leafyplace.com/types-of-birds/
% 
%
% 
%  This file contains code that helps you get started on the
%  k-means clustering assignment. 
%
%
%  For this part of the assignment, you will need to change some
%  parts of the code below for various experiments (e.g., changing
%  the number of clusters).


% Initialization
clear ; close all; clc

%% =========== Part 1: Load Image ============================

fprintf('===== Part 1: Load Image ===== \n');

% Instructions: The following code loads and display image bluebird.jped
%               Hint: you can use functions "imread()" and "imshow()"
% ============================================================

% ====================== YOUR CODE HERE ======================
% Step 1: read the image and store it in "img"
img = imread('bluebird.jpeg');

% Step 2: display the image
figure;
imshow(img);
title('Original Bluebird Image');

% ============================================================

fprintf('Program paused. Press enter to continue.\n');
pause;

%% =========== Part 2: Cluster Pixels with K-means =============
fprintf('===== Part 2: Cluster Pixels with K-means ===== \n');

% Instructions: The following code cluster the data points (pixels) into K 
%               clusters. Tune the value of K to see its impact.  
%
%               Procedure: 
%               First initilize the centroids
%               Then iterate following steps until convergence (iterate for a certain number of iterations)
%                   a: Assign each pixel into the cluster with centroid closest to it
%                   b: Update the centroids 
% ============================================================


% ====================== YOUR CODE HERE ======================
% Step 1: Configure the number of clusters
K = 20;  % you need to change this

% Step 2: scale the pixel values so that they fall within [0,1]
img_double = im2double(img);


% Step 3: convert the image as a 2d matrix 
% Hint: if an image is of dimension (n,m,c), then reshape it 
%       to a matrix of dimension (n*m,c)
[n, m, c] = size(img_double);
X = reshape(img_double, n*m, c);


% Step 4: initilize the cluster centroids
rng(42);
random_indices = randperm(size(X,1), K);
centroids = X(random_indices, :);


% Step 5: iterate to cluster the pixels
num_iterations = 50; % change this

SSE = zeros(num_iterations, 1);

for iter = 1:num_iterations

% Step 5a: assign each pixel into a cluster

distances = zeros(size(X,1), K);

for k = 1:K
    distances(:,k) = sum((X - centroids(k,:)).^2, 2);
end

[~, idx] = min(distances, [], 2);


% Step 5b: recalculate the centroids

for k = 1:K
    cluster_pixels = X(idx == k, :);

    if ~isempty(cluster_pixels)
        centroids(k,:) = mean(cluster_pixels, 1);
    end
end

% Calculate the Sum of Squared Error (SSE)

SSE(iter) = 0;

for k = 1:K
    cluster_pixels = X(idx == k, :);

    if ~isempty(cluster_pixels)
        SSE(iter) = SSE(iter) + ...
            sum(sum((cluster_pixels - centroids(k,:)).^2));
    end
end

fprintf('Iteration %d, SSE = %.6f\n', iter, SSE(iter));

end

% ============================================================
% Step 6: Plot a graph that shows the change of SSE (Sum of Squared Error) as a way
% to check convergence
figure;

plot(1:num_iterations, SSE, '-o', 'LineWidth', 1.5);
xlabel('Number of Iterations');
ylabel('Sum of Squared Error (SSE)');
title(['K-means Convergence (K = ', num2str(K), ')']);
grid on;

% Save the SSE graph
saveas(gcf, sprintf('SSE_K%d.png', K));

fprintf('Program paused. Press enter to continue.\n');
pause;

%% =========== Part 3: Construct the Compressed Image ================
fprintf('===== Part 3: Construct the Compressed Image ===== \n');

% Instructions: The following code construct and display the compressed image.
%               Hint: pixels within the same cluster have the same value as
%               the cluster centroid.  
%
% 
% ====================== YOUR CODE HERE ======================

% Assign each pixel to its nearest final centroid

distances = zeros(size(X,1), K);

for k = 1:K
    distances(:,k) = sum((X - centroids(k,:)).^2, 2);
end

[~, idx] = min(distances, [], 2);

% Construct the compressed image using cluster centroids

img_compressed = reshape(centroids(idx,:), n, m, c);


 
% ============================================================

% store the compressed image 
imwrite(img_compressed, sprintf('bluebird_compressed_K%d.jpeg', K));

% display the compressed image
fprintf('Compression is done. \n');
figure;
imshow(img_compressed)
title(['Compressed Bluebird Image (K = ', num2str(K), ')']);

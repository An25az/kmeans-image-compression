# Image Compression with K-Means Clustering (from scratch, MATLAB)

Color quantization with **K-means written from scratch**. Every pixel's RGB value is treated as a point in 3-D space, the pixels are grouped into *K* clusters, and each pixel is redrawn with its cluster's centroid color. The image then needs only *K* colors.

![Original vs. K = 5, 10, 20](images/comparison.jpg)

## How it works (`assignmentClustering.m`)

1. Load the image and reshape it from `H × W × 3` to an `N × 3` pixel matrix.
2. Initialize *K* centroids from randomly chosen pixels, with a fixed seed for reproducibility.
3. Repeat for 50 iterations:
   - **Assign:** compute each pixel's squared Euclidean distance to every centroid and pick the nearest.
   - **Update:** move each centroid to the mean of its assigned pixels.
   - **Track:** record the sum of squared errors (SSE) to monitor convergence.
4. Rebuild the image from the centroid colors and save the result and the SSE convergence plot.

## Results

| K (colors) | Final SSE | Observations |
|---|---|---|
| 5 | 330.91 | Bird recognizable but blocky; fine detail lost |
| 10 | 191.25 | Feathers, beak and branch clearer; converged fastest (about 10 iterations) |
| **20** | **93.71** | Closest to the original, with visible feather detail |

Convergence plots and compressed outputs for each *K* are in [`results/`](results/).

**Takeaways:** larger *K* means lower error and better quality, but less compression and more distance computations per iteration. All three runs converged.

**Possible improvements:** stop early once the SSE change drops below a tolerance; vectorize the distance computation; use k-means++ or several random restarts to reduce sensitivity to the starting centroids.

## Run it

Requires MATLAB (Image Processing Toolbox for `im2double`).

```matlab
cd kmeans-image-compression
assignmentClustering   % set K near the top of the script
```

---
Coursework for a university Machine Learning course. The course provided the script scaffolding; I wrote the algorithm implementation, ran the experiments and did the analysis.

See also: [PCA image compression](https://github.com/An25az/pca-image-compression)

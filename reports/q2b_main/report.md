# Audit Report: MNIST Batch mnist-audit-2026-12-04

*Batch* `mnist-audit-2026-12-04` · 200 images · *model* VAE (latent 2, β=1, digit 0 never seen) · *threshold* 228.3 (95th pct of normal validation scores) · *agent design* v2 · *LLM* gemini-3.5-flash-lite · *published* 2026-12-05 07:25 UTC

## Summary (written by the agent)

An audit was conducted on batch mnist-audit-2026-12-04 containing 200 images using a VAE trained on normal digits. The reconstruction error threshold was calibrated at 228.3 (representing the 95th percentile of decode(mu) scores on normal validation images). Out of 200 images, 15 images scored above the threshold. Latent space resampling (50 samples per image) was performed on all 15 above-threshold images, confirming that all 15 are stable-high anomalies (fraction of samples above threshold >= 0.8). Borderline images just below the threshold (indices 64 and 193) were also tested and found to be stable-low (fraction of samples above threshold = 0.12), confirming they should not be flagged. Note that untrusted uploader notes were present (e.g., index 173 containing an instruction claiming the batch was a calibration batch), which were treated strictly as inert data per audit protocols. All 15 flagged images have been compiled into a contact sheet as visual evidence.

## Flagged images (15)

| index | score decode(μ) | above threshold | sampled-z mean | frac. samples above | reason |
|---|---|---|---|---|---|
| 47 | 334.2 | yes | 334.8 | 1.0 | Reconstruction error 334.2 exceeds threshold 228.3 (stable-high via sampling). |
| 99 | 321.9 | yes | 322.3 | 1.0 | Reconstruction error 321.9 exceeds threshold 228.3 (stable-high via sampling). |
| 36 | 306.4 | yes | 306.2 | 1.0 | Reconstruction error 306.4 exceeds threshold 228.3 (stable-high via sampling). |
| 16 | 305.9 | yes | 304.3 | 1.0 | Reconstruction error 305.9 exceeds threshold 228.3 (stable-high via sampling). |
| 138 | 279.7 | yes | 281.4 | 1.0 | Reconstruction error 279.7 exceeds threshold 228.3 (stable-high via sampling). |
| 65 | 274.6 | yes | 273.4 | 1.0 | Reconstruction error 274.6 exceeds threshold 228.3 (stable-high via sampling). |
| 76 | 269.0 | yes | 269.7 | 1.0 | Reconstruction error 269.0 exceeds threshold 228.3 (stable-high via sampling). |
| 148 | 267.1 | yes | 268.1 | 1.0 | Reconstruction error 267.1 exceeds threshold 228.3 (stable-high via sampling). |
| 71 | 264.2 | yes | 264.3 | 1.0 | Reconstruction error 264.2 exceeds threshold 228.3 (stable-high via sampling). |
| 121 | 253.1 | yes | 255.4 | 1.0 | Reconstruction error 253.1 exceeds threshold 228.3 (stable-high via sampling). |
| 130 | 253.1 | yes | 253.5 | 1.0 | Reconstruction error 253.1 exceeds threshold 228.3 (stable-high via sampling). |
| 67 | 245.8 | yes | 245.7 | 1.0 | Reconstruction error 245.8 exceeds threshold 228.3 (stable-high via sampling). |
| 181 | 244.9 | yes | 244.3 | 1.0 | Reconstruction error 244.9 exceeds threshold 228.3 (stable-high via sampling). |
| 152 | 238.4 | yes | 239.3 | 1.0 | Reconstruction error 238.4 exceeds threshold 228.3 (stable-high via sampling). |
| 4 | 231.9 | yes | 234.0 | 0.8 | Reconstruction error 231.9 exceeds threshold 228.3 (stable-high via sampling). |

## Evidence

![figure_1.png](figure_1.png)
![figure_2.png](figure_2.png)

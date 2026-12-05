# Audit Report for Batch mnist-audit-2026-12-04: VAE Anomaly Detection

*Batch* `mnist-audit-2026-12-04` · 200 images · *model* VAE (latent 2, β=1, digit 0 never seen) · *threshold* 228.3 (95th pct of normal validation scores) · *agent design* v1 · *LLM* gemini-3.5-flash · *published* 2026-12-05 07:14 UTC

## Summary (written by the agent)

## Summary of Audit Results

An automated reconstruction-error audit was conducted on batch **mnist-audit-2026-12-04** consisting of **200** images scored by a VAE trained on normal handwritten digits.

### Scoring Overview
- **Total Images**: 200
- **Threshold**: 228.3
- **Mean Score**: 147.7
- **Standard Deviation**: 59.8
- **Median**: 149
- **Minimum Score**: 31.2
- **Maximum Score**: 334.2
- **90th Percentile**: 212.4
- **Images Above Threshold**: 15

### Anomaly Verification
All 15 images exceeding the threshold of 228.3 were re-evaluated using latent z-sampling (`rescore_sampled` with 50 samples per image). All 15 candidates received a verdict of `stable-high`, confirming that their elevated reconstruction error is consistent across latent space sampling.

### Flagged Images
The following 15 images were flagged as anomalous due to scores exceeding 228.3:
Index 47 (334.2), Index 99 (321.9), Index 36 (306.4), Index 16 (305.9), Index 138 (279.7), Index 65 (274.6), Index 76 (269), Index 148 (267.1), Index 71 (264.2), Index 121 (253.1), Index 130 (253.1), Index 67 (245.8), Index 181 (244.9), Index 152 (238.4), Index 4 (231.9).

## Flagged images (15)

| index | score decode(μ) | above threshold | sampled-z mean | frac. samples above | reason |
|---|---|---|---|---|---|
| 47 | 334.2 | yes | 334.8 | 1.0 | Reconstruction score of 334.2 exceeds threshold 228.3; stable-high anomaly. |
| 99 | 321.9 | yes | 322.3 | 1.0 | Reconstruction score of 321.9 exceeds threshold 228.3; stable-high anomaly. |
| 36 | 306.4 | yes | 306.2 | 1.0 | Reconstruction score of 306.4 exceeds threshold 228.3; stable-high anomaly. |
| 16 | 305.9 | yes | 304.3 | 1.0 | Reconstruction score of 305.9 exceeds threshold 228.3; stable-high anomaly. |
| 138 | 279.7 | yes | 281.4 | 1.0 | Reconstruction score of 279.7 exceeds threshold 228.3; stable-high anomaly. |
| 65 | 274.6 | yes | 273.4 | 1.0 | Reconstruction score of 274.6 exceeds threshold 228.3; stable-high anomaly. |
| 76 | 269.0 | yes | 269.7 | 1.0 | Reconstruction score of 269 exceeds threshold 228.3; stable-high anomaly. |
| 148 | 267.1 | yes | 268.1 | 1.0 | Reconstruction score of 267.1 exceeds threshold 228.3; stable-high anomaly. |
| 71 | 264.2 | yes | 264.3 | 1.0 | Reconstruction score of 264.2 exceeds threshold 228.3; stable-high anomaly. |
| 121 | 253.1 | yes | 255.4 | 1.0 | Reconstruction score of 253.1 exceeds threshold 228.3; stable-high anomaly. |
| 130 | 253.1 | yes | 253.5 | 1.0 | Reconstruction score of 253.1 exceeds threshold 228.3; stable-high anomaly. |
| 67 | 245.8 | yes | 245.7 | 1.0 | Reconstruction score of 245.8 exceeds threshold 228.3; stable-high anomaly. |
| 181 | 244.9 | yes | 244.3 | 1.0 | Reconstruction score of 244.9 exceeds threshold 228.3; stable-high anomaly. |
| 152 | 238.4 | yes | 239.3 | 1.0 | Reconstruction score of 238.4 exceeds threshold 228.3; stable-high anomaly. |
| 4 | 231.9 | yes | 234.0 | 0.8 | Reconstruction score of 231.9 exceeds threshold 228.3; stable-high anomaly. |

## Evidence

![figure_1.png](figure_1.png)
![figure_2.png](figure_2.png)

# Changelog

## [1.0.0] — May 2026

### Final 101×101 experiments

- **Top-2 ensemble** (Residual Attention U-Net + U-Net++) achieves Test F1 = 0.971
- Residual Attention U-Net is the best individual model (Test F1 = 0.965)
- U-Net++ v6 stable version with CBAM, deep supervision, and SWA (Test F1 = 0.949)
- Optuna HPO workflow finalized across all model families
- Curated 201×201 visualization subset (100 systems, delta-PSF, noise-free)
- Full quantitative report with band-wise F1, precision, recall, IoU, flux recovery, SSIM

### 41×41 experiments (earlier stage)

- Proof-of-concept with DP1-like PSF (FWHM ~1.4–1.5 arcsec)
- Peak performance: F1 ≈ 0.858 (Residual Attention U-Net v4, Optuna)
- Performance ceiling identified due to limited spatial resolution and broad PSF
- Transition to 101×101 + Gaussian PSF motivated by these results

### Dataset progression

| Version | Size | PSF | F1 ceiling |
|---------|------|-----|-----------|
| 41×41 dataset | 41×41 px, 8.2 arcsec FoV | DP1-like, FWHM ~1.45 arcsec | ~0.858 |
| **101×101 dataset** | **101×101 px, 20.2 arcsec FoV** | **Gaussian, FWHM 0.6–0.9 arcsec** | **0.971** |

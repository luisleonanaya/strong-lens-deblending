#!/usr/bin/env bash
# ============================================================
# setup_github.sh
# Initializes the local git repo and pushes to GitHub.
#
# Usage:
#   chmod +x setup_github.sh
#   ./setup_github.sh <github-username> <repo-name>
#
# Example:
#   ./setup_github.sh ovalenzuela strong-lens-deblending
# ============================================================

set -e

GITHUB_USER="${1:-your-username}"
REPO_NAME="${2:-strong-lens-deblending}"

echo "============================================"
echo " Setting up GitHub repo"
echo " User: $GITHUB_USER"
echo " Repo: $REPO_NAME"
echo "============================================"

# 1. Install nbstripout to avoid committing notebook outputs
pip install nbstripout --quiet
nbstripout --install   # installs git hook for this repo

# 2. Initialize git
git init
git config core.autocrlf false

# 3. Stage all files
git add README.md
git add .gitignore
git add LICENSE
git add CHANGELOG.md
git add requirements.txt
git add environment.yml
git add data/README_data.md
git add data/parameters_updated.fits
git add docs/
git add notebooks/

# 4. First commit
git commit -m "Initial release: strong gravitational lens deblending pipeline

- 11 numbered Jupyter notebooks (dataset generation → training → ensemble)
- Residual Attention U-Net best individual model (Test F1 = 0.965)
- Top-2 ensemble best overall result (Test F1 = 0.971)
- 101x101 multiband dataset with Gaussian PSF (0.6-0.9 arcsec)
- 5 photometric bands: g, r, i, z, y
- SLSim physical catalog (50,000 systems)
- Full technical report and executive summary in docs/"

# 5. Create GitHub repo via CLI (requires gh installed: https://cli.github.com)
echo ""
echo "Creating GitHub repository..."
if command -v gh &> /dev/null; then
    gh repo create "$REPO_NAME" \
        --public \
        --description "Supervised deep-learning deblending of strong gravitational lenses for LSST/Rubin — U-Net-based Einstein-ring recovery from multiband SLSim simulations" \
        --source=. \
        --push
    echo "Done! Repository available at: https://github.com/$GITHUB_USER/$REPO_NAME"
else
    echo ""
    echo "gh CLI not found. Push manually with:"
    echo ""
    echo "  git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git"
    echo "  git branch -M main"
    echo "  git push -u origin main"
    echo ""
    echo "Or create the repo at https://github.com/new first, then run the commands above."
fi

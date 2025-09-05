#!/bin/bash

# Panchamahabhuta Kardia Analyzer - Deployment Script
# This script sets up the GitHub Pages repository

echo "🫀 Setting up Panchamahabhuta Kardia Analyzer"
echo "============================================"

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is required but not installed. Please install Git first."
    exit 1
fi

# Get GitHub username
read -p "Enter your GitHub username: " GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ GitHub username is required"
    exit 1
fi

REPO_NAME="panchamahabhuta-analyzer"
REPO_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"

echo "📂 Repository URL: $REPO_URL"
echo "🌐 Site URL: https://$GITHUB_USERNAME.github.io/$REPO_NAME"

# Create directory and initialize repo
echo "📁 Creating repository directory..."
mkdir -p $REPO_NAME
cd $REPO_NAME

# Initialize git if not already a repo
if [ ! -d ".git" ]; then
    git init
    git remote add origin $REPO_URL
fi

# Create main application file
echo "📄 Creating index.html..."
cat > index.html << 'EOF'
<!-- Paste the HTML content from the first artifact here -->
EOF

# Create Jekyll config
echo "⚙️ Creating _config.yml..."
cat > _config.yml << EOF
title: "Panchamahabhuta Kardia Analyzer"
description: "FESI-APPI Framework for Constitutional Assessment using Kardia ECG Analysis"
baseurl: ""
url: "https://$GITHUB_USERNAME.github.io"

markdown: kramdown
highlighter: rouge
theme: minima

exclude:
  - README.md
  - deploy.sh
  - Gemfile
  - Gemfile.lock

plugins:
  - jekyll-feed
  - jekyll-sitemap

github_username: $GITHUB_USERNAME
EOF

# Create README
echo "📋 Creating README.md..."
cat > README.md << EOF
# Panchamahabhuta Kardia Analyzer

A web-based application that analyzes Kardia ECG PDF files using the FESI-APPI framework.

## Live Demo
Visit: https://$GITHUB_USERNAME.github.io/$REPO_NAME

## Features
- PDF processing with heart rate extraction
- FESI-APPI framework implementation
- Panchamahabhuta element analysis
- Constitutional phenotyping

## Usage
1. Upload a Kardia PDF file
2. View analysis results
3. Interpret constitutional patterns

## Framework
This tool implements the FESI-APPI framework for constitutional assessment through ECG analysis.

For detailed documentation, see: [Framework Documentation](docs/framework.md)
EOF

# Create docs directory and framework documentation
echo "📚 Creating documentation..."
mkdir -p docs
cat > docs/framework.md << 'EOF'
# FESI-APPI Framework Documentation

[Paste the framework documentation content here]
EOF

# Create .gitignore
echo "🚫 Creating .gitignore..."
cat > .gitignore << 'EOF'
.DS_Store
.jekyll-cache/
_site/
Gemfile.lock
node_modules/
*.log
EOF

# Add and commit files
echo "📦 Adding files to git..."
git add .
git commit -m "Initial commit: Panchamahabhuta Kardia Analyzer setup"

echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Create repository '$REPO_NAME' on GitHub"
echo "2. Push to GitHub: git push -u origin main"
echo "3. Enable GitHub Pages in repository settings"
echo "4. Replace placeholder content in index.html with the actual application code"
echo "5. Update docs/framework.md with the complete framework documentation"
echo ""
echo "Your site will be available at:"
echo "🌐 https://$GITHUB_USERNAME.github.io/$REPO_NAME"
EOF
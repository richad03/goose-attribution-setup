#!/bin/bash

# Script to push goose-attribution-setup to GitHub
# Run this after creating the GitHub repository

echo "🚀 Pushing Goose Attribution Setup to GitHub..."
echo ""

# Check if we're in the right directory
if [[ ! -f "README.md" ]] || [[ ! -f "setup.sh" ]]; then
    echo "❌ Error: Please run this script from the goose-attribution-setup directory"
    exit 1
fi

# Add GitHub remote
echo "📡 Adding GitHub remote..."
git remote add origin https://github.com/richad03/goose-attribution-setup.git

# Push to GitHub
echo "⬆️ Pushing to GitHub..."
git push -u origin main

echo ""
echo "✅ Successfully pushed to GitHub!"
echo ""
echo "🔗 Your repository should now be available at:"
echo "   https://github.com/richad03/goose-attribution-setup"
echo ""
echo "📋 Next steps:"
echo "1. Visit the GitHub repository"
echo "2. Create a PR if needed, or share the repository directly"
echo "3. Use the Slack message template from SETUP_GITHUB.md"
echo ""

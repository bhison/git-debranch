#!/bin/bash

# Publish script for git-debranch

echo "🚀 Publishing git-debranch to npm..."

# Check if we're logged into npm
if ! npm whoami &> /dev/null; then
    echo "❌ Not logged into npm. Please run 'npm login' first."
    exit 1
fi

# Check if package.json exists
if [ ! -f "package.json" ]; then
    echo "❌ package.json not found!"
    exit 1
fi

# Get current version
CURRENT_VERSION=$(node -p "require('./package.json').version")
echo "📦 Current version: $CURRENT_VERSION"

# Ask for new version
echo "Enter new version (or press Enter to keep $CURRENT_VERSION):"
read NEW_VERSION

if [ -n "$NEW_VERSION" ]; then
    npm version $NEW_VERSION --no-git-tag-version
    echo "✅ Version updated to $NEW_VERSION"
fi

# Publish to npm
echo "📤 Publishing to npm..."
npm publish

if [ $? -eq 0 ]; then
    echo "🎉 Successfully published git-debranch!"
    echo "📋 Your friends can now install it with: npm install -g git-debranch"
else
    echo "❌ Failed to publish. Check the error messages above."
    exit 1
fi

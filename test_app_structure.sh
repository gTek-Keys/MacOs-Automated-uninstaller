#!/bin/bash

# Test script to validate the macOS app bundle structure
# This script checks that all required files are in place

set -euo pipefail

readonly APP_PATH="/home/runner/work/MacOs-Automated-uninstaller/MacOs-Automated-uninstaller/macOS Cleaner.app"

echo "Testing macOS Cleaner app bundle structure..."

# Check if app bundle exists
if [[ ! -d "$APP_PATH" ]]; then
    echo "❌ App bundle not found at: $APP_PATH"
    exit 1
fi
echo "✅ App bundle found"

# Check Contents directory
if [[ ! -d "$APP_PATH/Contents" ]]; then
    echo "❌ Contents directory not found"
    exit 1
fi
echo "✅ Contents directory found"

# Check Info.plist
if [[ ! -f "$APP_PATH/Contents/Info.plist" ]]; then
    echo "❌ Info.plist not found"
    exit 1
fi
echo "✅ Info.plist found"

# Check MacOS directory and executable
if [[ ! -d "$APP_PATH/Contents/MacOS" ]]; then
    echo "❌ MacOS directory not found"
    exit 1
fi
echo "✅ MacOS directory found"

if [[ ! -f "$APP_PATH/Contents/MacOS/macOS_Cleaner" ]]; then
    echo "❌ Main executable not found"
    exit 1
fi
echo "✅ Main executable found"

# Check if executable has proper permissions
if [[ ! -x "$APP_PATH/Contents/MacOS/macOS_Cleaner" ]]; then
    echo "❌ Main executable not executable"
    exit 1
fi
echo "✅ Main executable has proper permissions"

# Check Resources directory
if [[ ! -d "$APP_PATH/Contents/Resources" ]]; then
    echo "❌ Resources directory not found"
    exit 1
fi
echo "✅ Resources directory found"

# Check configuration file
if [[ ! -f "$APP_PATH/Contents/Resources/cleanup_patterns.conf" ]]; then
    echo "❌ Cleanup patterns configuration not found"
    exit 1
fi
echo "✅ Cleanup patterns configuration found"

# Validate Info.plist structure (if plutil is available)
if command -v plutil >/dev/null 2>&1; then
    if ! plutil -lint "$APP_PATH/Contents/Info.plist" >/dev/null 2>&1; then
        echo "❌ Info.plist is not valid"
        exit 1
    fi
    echo "✅ Info.plist is valid"
else
    # Basic XML structure check
    if [[ $(head -1 "$APP_PATH/Contents/Info.plist") == *"<?xml"* ]]; then
        echo "✅ Info.plist appears to be valid XML (plutil not available for full validation)"
    else
        echo "❌ Info.plist does not appear to be valid XML"
        exit 1
    fi
fi

# Check script syntax
if ! bash -n "$APP_PATH/Contents/MacOS/macOS_Cleaner"; then
    echo "❌ Main script has syntax errors"
    exit 1
fi
echo "✅ Main script syntax is valid"

echo ""
echo "🎉 All tests passed! The macOS Cleaner app bundle is properly structured."
echo ""
echo "App bundle structure:"
find "$APP_PATH" -type f | sed 's|.*/macOS Cleaner.app/|  |' | sort

exit 0
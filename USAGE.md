# macOS Cleaner Usage Guide

## Overview

macOS Cleaner is a universal .app bundle designed to comprehensively clean your macOS system through multiple cleanup modules. It provides an intuitive interface for removing applications, cleaning developer files, finding duplicates, and performing system maintenance.

## Installation

1. Download the latest release from the repository
2. Copy `macOS Cleaner.app` to your Applications folder
3. Right-click and select "Open" the first time (to bypass Gatekeeper)

## Main Features

### 1. App Uninstaller

**Purpose**: Completely remove applications and their leftover files

**What it does**:
- Scans `/Applications` for installed apps
- Presents a list for you to select which apps to uninstall  
- Removes the app and associated files from:
  - `~/Library/Preferences/`
  - `~/Library/Caches/`
  - `~/Library/Application Support/`
  - `~/Library/LaunchAgents/`
  - `/Library/LaunchDaemons/`
  - `/Library/Application Support/`
  - `/Library/Preferences/`

**How to use**:
1. Select "App Uninstaller" from the main menu
2. Choose apps from the presented list
3. Review the files to be deleted
4. Confirm deletion

### 2. Developer Cleanup

**Purpose**: Clean Xcode and development-related files that can consume large amounts of disk space

**What it cleans**:
- Xcode derived data (`~/Library/Developer/Xcode/DerivedData`)
- Xcode archives (`~/Library/Developer/Xcode/Archives`)
- iOS Simulator data (`~/Library/Developer/CoreSimulator/Devices`)
- Xcode caches (`~/Library/Caches/com.apple.dt.Xcode`)
- Device support files for iOS, watchOS, tvOS

**How to use**:
1. Select "Developer Cleanup" from the main menu
2. Review the total size of files to be cleaned
3. Confirm to proceed with cleanup
4. Admin privileges will be requested if needed

### 3. Duplicate Finder

**Purpose**: Detect duplicate files by content (not just name) across user directories

**File types searched**:
- Documents: PDF, DOC, DOCX, TXT
- Images: JPG, JPEG, PNG, GIF
- Media: MP3, MP4

**Search locations**:
- `~/Documents`
- `~/Downloads`
- `~/Desktop`
- `~/Pictures`

**How to use**:
1. Select "Duplicate Finder" from the main menu
2. Wait for the scan to complete
3. Review the generated list of duplicates
4. Manually review and delete duplicates as needed

### 4. Full System Clean

**Purpose**: Comprehensive system cleanup combining multiple operations

**What it includes**:
- System and user cache cleanup
- Log file maintenance  
- Temporary file removal
- Developer file cleanup
- Duplicate detection

**How to use**:
1. Select "Full System Clean" from the main menu
2. Confirm you want to proceed with all operations
3. Wait for completion (may take several minutes)
4. Admin privileges will be requested for system-level operations

## Security Features

- **Admin Privilege Escalation**: Only requests admin access when needed for system-level operations
- **Interactive Confirmation**: Always shows what will be deleted before proceeding
- **Detailed Logging**: All operations are logged to `/tmp/macos_cleaner.log`
- **Safe File Handling**: Robust error checking prevents accidental data loss

## Configuration

The app uses `/Contents/Resources/cleanup_patterns.conf` to define cleanup patterns for different applications. This file can be extended to support additional applications.

### Adding Custom Cleanup Patterns

Edit the `cleanup_patterns.conf` file and add entries in the format:
```
APP_NAME:PATH_PATTERN:DESCRIPTION
```

Example:
```
My App:~/Library/Preferences/com.mycompany.myapp*:My App preferences
My App:~/Library/Caches/com.mycompany.myapp*:My App caches
```

## Troubleshooting

### App Won't Open
- Right-click the app and select "Open" to bypass Gatekeeper
- Check Console.app for any error messages

### Permission Denied Errors
- The app will automatically request admin privileges when needed
- Ensure you have admin access on your Mac

### Files Not Found
- Some cleanup operations only apply if you have the relevant software installed
- Empty results are normal if no files match the cleanup patterns

## Log Files

All operations are logged to `/tmp/macos_cleaner.log`. Check this file if you need to:
- See what files were deleted
- Troubleshoot any issues
- Verify the app is working correctly

## Safety Notes

- **Always review** the list of files before confirming deletion
- **Create backups** of important data before running system-wide cleanup
- **Test with non-critical** apps first to ensure the tool works as expected
- **Keep the app updated** for the latest cleanup patterns and bug fixes

## System Requirements

- macOS 10.14 (Mojave) or later
- Admin privileges for system-level cleanup operations
- Sufficient disk space for temporary duplicate detection files
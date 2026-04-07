#!/bin/bash

# Fix for chrome_crashpad_handler Mach port error on macOS Tahoe
# This script disables the crashpad handler to prevent repeated log spam

echo "🔧 Fixing UGREEN NAS crashpad_chrome_helper Mach port error..."
echo ""

# Find the app path
APP_PATHS=(
    "/Applications/UGREEN NAS.app"
    "$HOME/Applications/UGREEN NAS.app"
)

APP_FOUND=""
for path in "${APP_PATHS[@]}"; do
    if [ -d "$path" ]; then
        APP_FOUND="$path"
        break
    fi
done

if [ -z "$APP_FOUND" ]; then
    echo "❌ UGREEN NAS.app not found in common locations."
    echo "Please provide the full path to the app:"
    read CUSTOM_PATH
    if [ -d "$CUSTOM_PATH" ]; then
        APP_FOUND="$CUSTOM_PATH"
    else
        echo "❌ Invalid path. Exiting."
        exit 1
    fi
fi

echo "✅ Found app at: $APP_FOUND"

CRASHPAD_HANDLER="$APP_FOUND/Contents/Frameworks/Electron Framework.framework/Helpers/chrome_crashpad_handler"

if [ ! -f "$CRASHPAD_HANDLER" ]; then
    echo "❌ chrome_crashpad_handler not found at expected path."
    exit 1
fi

# Check if file has execute permissions
if [ -x "$CRASHPAD_HANDLER" ]; then
    echo "🔒 Disabling chrome_crashpad_handler..."
    chmod -x "$CRASHPAD_HANDLER" 2>/dev/null || {
        echo ""
        echo "⚠️ Permission denied. Trying with sudo..."
        sudo chmod -x "$CRASHPAD_HANDLER"
    }
else
    echo "✅ chrome_crashpad_handler is already disabled."
fi

# Verify
if [ ! -x "$CRASHPAD_HANDLER" ]; then
    echo ""
    echo "✅ Fix applied successfully!"
    echo "   chrome_crashpad_handler permissions have been removed."
    echo "   The Mach port error messages should no longer appear."
else
    echo ""
    echo "❌ Fix may not have been applied. Please check manually."
    exit 1
fi

echo ""
echo "📝 Note: Crash reporting is now disabled. The app works normally without it."
echo "        To re-enable: chmod +x '$CRASHPAD_HANDLER'"
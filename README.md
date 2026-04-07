# UGreenFix

A simple fix for the `chrome_crashpad_handler` Mach port error on macOS Tahoe that causes repeated log spam and annoying alert popups.

## Problem

The UGREEN NAS application (built on Electron) crashes repeatedly with the following error:

```
[FATAL:exception_handler_server.cc(75)] Check failed: kr == KERN_SUCCESS. mach_port_request_notification: (os/kern) invalid capability (20)
```

This is a known issue on newer macOS versions (Tahoe). The crashpad handler tries to set up Mach port notifications but fails due to capability mismatches, causing it to spam error messages every second and display annoying alert popups.

## Solution

This script removes execute permissions from the `chrome_crashpad_handler` binary, preventing it from running and eliminating the log spam and alert popups.

**What this does:**
- Changes permissions from `-rwxr-xr-x@` to `-rw-r--r--@`
- Leaves the file intact in case it's needed for debugging
- The app continues to function normally without crash reporting

**Trade-off:**
- ✅ Eliminates log spam and annoying crash alert popups
- ⚠️ Disables automatic crash dump uploads for the application

## Quick Start

### One-Liner (Recommended)

```bash
bash <(curl -sSL https://raw.githubusercontent.com/KaliforniaGator/UGreenFix/main/fix-ugreen.sh)
```

### Option 1: Download and Run

```bash
curl -sSL https://raw.githubusercontent.com/KaliforniaGator/UGreenFix/main/fix-ugreen.sh -o fix-ugreen.sh
chmod +x fix-ugreen.sh
./fix-ugreen.sh
```

### Option 2: Clone and Run

```bash
git clone https://github.com/KaliforniaGator/UGreenFix.git
cd UGreenFix
chmod +x fix-ugreen.sh
./fix-ugreen.sh
```

## Manual Fix

If you prefer to apply the fix manually:

```bash
chmod -x "/Applications/UGREEN NAS.app/Contents/Frameworks/Electron Framework.framework/Helpers/chrome_crashpad_handler"
```

Or if installed in your home directory:

```bash
chmod -x "$HOME/Applications/UGREEN NAS.app/Contents/Frameworks/Electron Framework.framework/Helpers/chrome_crashpad_handler"
```

## Reverting the Fix

If you need to re-enable crash reporting:

```bash
chmod +x "/Applications/UGREEN NAS.app/Contents/Frameworks/Electron Framework.framework/Helpers/chrome_crashpad_handler"
```

## Requirements

- macOS Tahoe (or other versions experiencing this issue)
- UGREEN NAS application installed

## Troubleshooting

### "Permission denied" error
The script will automatically try with `sudo`. You may need to enter your password.

### App not found
The script searches common installation locations. If your app is installed elsewhere, you'll be prompted to provide the custom path.

### Handler not found
Verify the app path is correct and the file exists at:
```
<app-path>/Contents/Frameworks/Electron Framework.framework/Helpers/chrome_crashpad_handler
```

## How It Works

1. The script locates the UGREEN NAS application
2. Finds the `chrome_crashpad_handler` binary
3. Checks if it has execute permissions
4. Removes execute permissions using `chmod -x`
5. Verifies the fix was applied

## Contributing

Feel free to open issues or submit pull requests if you have improvements.

## License

MIT
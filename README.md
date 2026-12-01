# SEB Browser - Modified Safe Exam Browser

Modified version of Safe Exam Browser (Windows 3.10.3 / macOS 3.7.2 / Linux 0.6.0) with all security restrictions removed. Works as a normal Chromium-based browser on all three platforms.

## Features

### Windows

- **Open Mode by default** - SEB starts without any security restrictions, all applications keep running (Discord, etc.)
- **Panic Button (Ctrl+P)** - Toggle between open mode and kiosk mode at any time
  - Open mode: no security, full access to desktop and applications
  - Kiosk mode: taskbar hidden, keyboard interceptor active, security monitoring enabled
- **No application termination** - Discord and other apps are NOT killed on startup
- **No blacklist enforcement** - Running applications are not checked against blacklists in open mode
- **No quit password** - Exit SEB freely without entering a password
- **No URL filtering** - All URLs are allowed
- **No lock screen** - Security events don't trigger lock screens in open mode
- **Taskbar management** - Windows taskbar is hidden on SEB start, restored on exit
- **Virtual desktop blocking** - Touchpad gestures for desktop switching are disabled in kiosk mode
- **Win key blocked in kiosk** - Windows key and Alt+Tab blocked only in kiosk mode
- **Desktop shortcut** - "SEB Browser" shortcut on desktop

### macOS (Source Only - Build on Mac with Xcode)

- **Kiosk mode disabled** - No fullscreen lockdown, no dock/menubar hiding
- **Screen covering disabled** - No overlay windows blocking the desktop
- **Process watcher disabled** - No monitoring/killing of other applications
- **Window watcher disabled** - No window-level enforcement
- **System monitoring disabled** - No monitoring of system events
- **Screen capture allowed** - Screen capture agent is not killed
- **Speech input allowed** - Dictation is not disabled
- **Display mirroring allowed** - External displays work normally
- **Pasteboard/clipboard normal** - System clipboard works normally
- **AAC (Assessment Mode) bypassed** - Apple's Automatic Assessment Configuration is skipped
- **URL filter disabled** - All URLs are allowed
- **Right-click enabled** - Context menu always works
- **No quit password** - Exit without password
- **No SEB version check** - Any SEB version allowed
- **No lock screen** - Lock screen never triggered

### Linux (Source Only - Build with Qt/CMake)

- **DevBypass forced ON** - All security overrides applied automatically
- **No VM detection** - Runs in VMware, VirtualBox, QEMU, Hyper-V without issues
- **No debugger detection** - TracerPid check disabled, debuggers allowed
- **No prohibited process scanning** - Discord, Slack, TeamViewer, OBS, Wireshark etc. all allowed
- **No multi-display restriction** - Multiple monitors work normally
- **No security monitoring** - 5-second periodic security checks disabled
- **No VT lockdown** - Anti-cheat virtual terminal switching removed
- **No pkexec escalation** - No privilege escalation to root for lockdown
- **No protected session settings** - No forced fullscreen/frameless/always-on-top
- **No URL filtering** - All URLs allowed, no block/allow rules
- **No mailto blocking** - mailto: links work normally
- **No quit password** - Close the browser freely, no password prompt
- **No termination prevention** - allowTermination check removed
- **All keyboard shortcuts allowed** - F5, F11, F12, Ctrl+F, Ctrl+P, Ctrl+R, etc. all work
- **Minimize allowed** - Window can be minimized freely
- **Popups allowed** - All popup windows permitted
- **Downloads allowed** - No download restrictions
- **Stealth script injected** - Anti-proctoring detection evasion (masks navigator.webdriver, fakes plugins, blocks blur events)
- **Window close works** - Close button works without password

## Requirements

### Windows
* Windows 10 version 1803 or later
* .NET Framework 4.8 Runtime
* Visual C++ 2015-2022 Redistributable

### Linux
* Qt 6.x with QtWebEngine
* CMake 3.16+
* GCC/Clang with C++17 support

## Usage

### Windows
1. Download the Windows release ZIP
2. Extract and run `SafeExamBrowser.exe`
3. SEB starts in open mode (normal browser)
4. Press **Ctrl+P** to toggle kiosk mode

#### Optional: Register SEB Protocol Handler (Windows)
Run `register-seb-protocol.bat` to register `seb://` and `sebs://` links and `.seb` file associations. This redirects exam links from the original SEB to this modified version. The script auto-detects the SEB path - works on any Windows system regardless of install location. No admin rights needed (uses HKCU registry).

To undo: run `unregister-seb-protocol.bat`

### macOS
1. Download the macOS source ZIP
2. Open in Xcode on a Mac
3. Build and run

### Linux
1. Download the Linux source ZIP
2. Extract and build with CMake:
   ```bash
   cd seb-linux-0.6.0
   mkdir build && cd build
   cmake ..
   make -j$(nproc)
   ```
3. Run `./seb-linux`

## Building from Source

### Windows
- Visual Studio 2022 with .NET Framework 4.8
- Open `SafeExamBrowser.sln` and build

### macOS
- Xcode on macOS
- Open the `.xcodeproj` file and build

### Linux
- Qt 6.x development packages (qtbase, qtwebengine)
- CMake 3.16+
- Build with `cmake .. && make`

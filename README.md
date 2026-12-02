### Windows scripts for productivity (and personal usage)  
![Lint & Test](https://github.com/maloymanna/winscripts/actions/workflows/lint-test.yml/badge.svg)
- 🔘 [toggleEdgeBookmarks.ps1](./toggleEdgeBookmarks.bat) - toggles Edge browser bookmarks bar between icons and icons+labels
- 🔁 [toggleEdgeBookmarkIcons.ps1](./toggleEdgeBookmarkIcons.ps1) - Closes and reopens Edge during toggle of Edge browser bookmarks bar between icons and icons+labels
  - 💻Use above scripts with [toggleEdgeBookmarks.bat](./toggleEdgeBookmarks.cmd) batch wrapper.
    - Create a shortcut, and pin to Taskbar
    - Right click shortcut > Properties > Set Run to **Minimized** (pevents flashing console window)
- [toggleTheme.cmd](./toggleTheme.cmd) - 1-click toggle between Win11 Light and Dark themes applied systemwide. Also applies to Notepad++ by restarting it
- [fixWinClock.ps1](./fixWinClock.ps1) - Fix for [Win11 25H2 update bug](https://learn.microsoft.com/en-in/answers/questions/5925889/windows-11-25h2-taskbar-clock-and-system-tray-icon) causing disappearance of taskbar clock and system tray icons. Restarts Win explorer to fix it


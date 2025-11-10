# Simple Desktop Sorter

Small PowerShell script to tidy a cluttered Windows Desktop. 
It makes a `Desk` folder, creates `txt`, `pdf`, `images`, and `other` inside it, then moves:
- all **folders** on the Desktop directly into `Desk`
- **files** into the matching subfolder (`.txt`, `.pdf`, common image types) or `other`
- ignores `.lnk` shortcuts

I made it for myself to use and thought I’d share it for all those with cluttered desktops :)

## Usage
1. Save the script as `SimpleDesktopSort.ps1` on your Desktop.
2. Right click and run with powershell

# Optimize Script

A simple batch script that cleans temporary files and caches on Windows 10.

## What it does

| Step | Action |
|------|--------|
| 1 | Cleans the Windows Temp folder (`%SystemRoot%\Temp`) |
| 2 | Cleans the user Temp folder (`%TEMP%`) |
| 3 | Clears stuck print jobs (stops and restarts the Print Spooler service) |
| 4 | Clears the Windows Update download cache (`SoftwareDistribution\Download`) |
| 5 | Clears the recent files list |
| 6 | Flushes the DNS cache |

Files that are currently in use are skipped. This is normal.

## Requirements

- Windows 10 (should also work on Windows 11)
- Administrator rights (the script asks for them automatically)

## Usage

1. Download `optimize.bat`.
2. Double-click it.
3. Click **Yes** on the User Account Control prompt.
4. Wait until you see `computer optimize done...`. The window closes on its own.

## Notes

- **Prefetch is not cleaned by default.** Windows uses the Prefetch folder to launch programs faster, so deleting it slows down the first launch of your apps. To enable it anyway, open the script in a text editor and remove the `::` at the start of the Prefetch line.
- **Browser data (cookies, history) is not touched**, so you won't be logged out of websites.
- **Antivirus warnings:** Some antivirus programs (for example ESET) may block this script because it relaunches itself as administrator and stops Windows services. This is a false positive caused by heuristic detection. If it is blocked, you can add an exception or use Windows' built-in **Disk Cleanup** tool instead.

## Disclaimer

Use at your own risk. The script only deletes temporary files and caches, but it is a good idea to read it before running it.

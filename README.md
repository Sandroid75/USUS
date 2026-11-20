# Ubuntu System Update Script (`update_system.sh`)

A lightweight, automated Bash script designed to keep Ubuntu Server systems up to date, clean, and free of residual packages.

## ✨ Features

* **Root Privilege Verification:** Ensures the script is executed with `sudo` / `root` permissions before making any system changes.
* **Fail-Safe Execution:** Uses `set -e` to immediately stop execution if any critical error occurs.
* **Full System Upgrade:** Updates package lists (`apt update`) and performs a complete distribution upgrade (`apt full-upgrade`), intelligently handling new dependencies.
* **Deep Cleanup:** 
  * Removes orphaned dependencies and obsolete packages (`apt autoremove --purge`).
  * Detects and purges residual configuration files (`rc` state) from previously uninstalled software (`apt purge`).
  * Clears out the local repository of retrieved package files (`apt clean`).
* **Reboot Detection:** Checks `/var/run/reboot-required` at the end of the process to notify you if a kernel or base library update requires a system restart.
* **TTY-Aware Colored Output:** Formats status messages with clear, color-coded indicators when run interactively, while remaining safe for non-interactive logs/cron jobs.

---

## 📋 Prerequisites

* An **Ubuntu** or **Debian-based** Linux distribution (tested on Ubuntu Server for Raspberry Pi & Ubuntu Desktop).
* `sudo` or `root` access.

---

## 🚀 Installation & Usage

1. **Clone the repository** (or download the script directly):
   ```bash
   git clone https://github.com/Sandroid75/USUS.git
   cd USUS
   ```

2. **Make the script executable:**
   ```bash
   chmod +x update_system.sh
   ```

3. **Run the script with `sudo`:**
   ```bash
   sudo ./update_system.sh
   ```

*(Optional)* To run the script from anywhere in your terminal without specifying its path, move it to `/usr/local/bin/`:
```bash
sudo cp update_system.sh /usr/local/bin/update-system
sudo update-system
```

---

## ⏰ Automating with Cron (Optional)

You can schedule this script to run automatically every week (e.g., every Sunday at 3:00 AM) and save the output to a log file.

1. Open the root crontab:
   ```bash
   sudo crontab -e
   ```

2. Add the following line at the bottom of the file:
   ```cron
   0 3 * * 0 /path/to/update_system.sh >> /var/log/update_system.log 2>&1
   ```
   *(Make sure to replace `/path/to/update_system.sh` with the actual path where you saved the script).*

---

## ⚠️ Disclaimer

**Copyleft (L) 2026 Sandroid75**  
This script updates, upgrades, and cleans up your Ubuntu system. You can use, modify, and run this script at your own risk with **ABSOLUTELY NO WARRANTY**.

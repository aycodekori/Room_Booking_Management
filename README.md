# Room Booking System

A small, easy-to-read room booking system written in **Bash**. It runs in the terminal on Linux, macOS and Windows.

> Academic project - BUBT (Bangladesh University of Business & Technology)

---

## Features

| # | Feature | Details |
|---|---------|---------|
| 1 | Book a room | Enter room, dates, guest name and phone. The total is calculated automatically (nights x rate). |
| 2 | Cancel a booking | Cancel any active booking using its booking ID. |
| 3 | View bookings | Shows booked and cancelled bookings in separate lists. |

Double booking is prevented: the same room cannot be booked twice for overlapping dates.

---

## Project Structure

```
Room_Booking_Management/
|-- room_booking.sh     # the whole program
|-- data/
|   |-- rooms.txt       # room list (room|type|price)
|   `-- bookings.txt    # created automatically on the first booking
|-- .gitattributes
|-- .gitignore
`-- README.md
```

---

## Requirements

| OS | What you need | How to check |
|----|---------------|--------------|
| Linux | `bash` (preinstalled), `git` or `unzip` | `git --version` |
| macOS | Terminal (preinstalled), `git` | `git --version` |
| Windows | Git for Windows (includes Git Bash) | Search "Git Bash" in the Start Menu |

**Windows note:** `.sh` files do not run in CMD or PowerShell. Use **Git Bash** (easiest) or **WSL**.

---

## How to Run

You can get the project in two ways:

- **Option 1:** `git clone`
- **Option 2:** ZIP download

Follow the section for your operating system.

---

## Linux (Ubuntu / Debian / Fedora)

### Option 1: git clone

1. Open a terminal (`Ctrl + Alt + T`).

2. Check that Git is installed:
   ```bash
   git --version
   ```
   If it is missing, install it:
   ```bash
   sudo apt update
   sudo apt install git -y        # Ubuntu / Debian
   # sudo dnf install git -y      # Fedora
   ```

3. Clone the repository:
   ```bash
   git clone https://github.com/aycodekori/Room_Booking_Management.git
   ```

4. Go into the project folder:
   ```bash
   cd Room_Booking_Management
   ```

5. Run the program:
   ```bash
   bash room_booking.sh
   ```

### Option 2: ZIP file

1. Download the ZIP file (for example into `Downloads`).

2. Open a terminal and make sure `unzip` is installed:
   ```bash
   sudo apt install unzip -y
   ```

3. Extract the ZIP:
   ```bash
   cd ~/Downloads
   unzip Room_Booking_Management.zip
   ```
   You can also right-click the ZIP in your file manager and choose **Extract Here**.

4. Go into the project folder:
   ```bash
   cd Room_Booking_Management
   ```

5. Run the program:
   ```bash
   bash room_booking.sh
   ```

---

## macOS

### Option 1: git clone

1. Open Terminal: press `Cmd + Space`, type `Terminal`, press Enter.

2. Check that Git is installed:
   ```bash
   git --version
   ```
   If Git is missing, macOS shows a popup ("Install Command Line Developer Tools"). Click **Install**, then run the command again when it finishes.

3. Clone the repository:
   ```bash
   git clone https://github.com/aycodekori/Room_Booking_Management.git
   ```

4. Go into the project folder:
   ```bash
   cd Room_Booking_Management
   ```

5. Run the program:
   ```bash
   bash room_booking.sh
   ```

### Option 2: ZIP file

1. Download the ZIP file (it usually goes to `Downloads`).

2. Double-click the ZIP file. The folder is extracted automatically.

3. Open Terminal and go into the folder:
   ```bash
   cd ~/Downloads/Room_Booking_Management
   ```
   If the folder name is different (for example `Room_Booking_Management-main`), use that name instead.

4. Run the program:
   ```bash
   bash room_booking.sh
   ```

---

## Windows

Install **Git for Windows** first. It includes **Git Bash**, a terminal that can run `.sh` files.

### One-time setup: install Git for Windows

1. Go to https://git-scm.com/download/win and let the download start.
2. Open the installer and click **Next** through the options (the defaults are fine), then click **Install**.
3. When it finishes, you can find **Git Bash** in the Start Menu.

### Option 1: git clone

1. Open the folder where you want the project (for example `Desktop`), right-click an empty area and choose **Git Bash Here**.

2. Clone the repository:
   ```bash
   git clone https://github.com/aycodekori/Room_Booking_Management.git
   ```

3. Go into the project folder:
   ```bash
   cd Room_Booking_Management
   ```

4. Run the program:
   ```bash
   bash room_booking.sh
   ```

### Option 2: ZIP file

1. Download the ZIP file.

2. Right-click the ZIP and choose **Extract All... > Extract**. Do not run the program from inside the ZIP; extract it first.

3. Open the extracted folder (the one that contains `room_booking.sh`), right-click an empty area and choose **Git Bash Here**.

4. Run the program:
   ```bash
   bash room_booking.sh
   ```

### Alternative: WSL (Windows Subsystem for Linux)

If WSL is installed, type `wsl` in PowerShell to open a Linux terminal, then follow the **Linux** steps above.

---

## How to Use

When the program starts, it shows this menu:

```
1) Book room   2) Cancel booking   3) View bookings   0) Exit
Choose:
```

### 1. Book a room

Type `1` and press Enter, then answer the prompts:

```
Available rooms:
  101 (Single) - 1500 BDT/night
  102 (Single) - 1500 BDT/night
  ...
Room number: 101
Check-in  (YYYY-MM-DD): 2026-12-10
Check-out (YYYY-MM-DD): 2026-12-12
Guest name: Rahim
Phone: 01711000001
Booked! ID: BK001 | 2 night(s) | Total: 3000 BDT
```

- Dates must use the `YYYY-MM-DD` format.
- Check-out must be after check-in.
- If the room is already booked for those dates, the booking is rejected.

### 2. Cancel a booking

Type `2` and press Enter, then enter the booking ID:

```
Booking ID: BK001
Booking BK001 cancelled.
```

### 3. View bookings

Type `3` and press Enter:

```
--- Booked ---
BK002 | Room 102 | Sadia (01811000002) | 2026-12-10 to 2026-12-13 | 4500 BDT
--- Cancelled ---
BK001 | Room 101 | Rahim (01711000001) | 2026-12-10 to 2026-12-12 | 3000 BDT
```

### Exit

Type `0` and press Enter.

---

## Data Format

All data is stored in plain text files, with fields separated by `|`:

```
rooms.txt      room|type|price
bookings.txt   id|room|guest|phone|checkin|checkout|nights|total|status
```

**To add a new room**, open `data/rooms.txt` and add a line, for example:

```
401|Suite|10000
```

**To clear all bookings**, delete `data/bookings.txt`.

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| `git: command not found` | Install Git (see Requirements). |
| `No such file or directory` | Make sure you are in the right folder. Run `pwd` and `ls` and check that `room_booking.sh` is listed. |
| `Permission denied` | Run it with `bash room_booking.sh` instead of `./room_booking.sh`. |
| `bad interpreter` or `\r` errors (file came from Windows) | Run `sed -i 's/\r$//' room_booking.sh` (on macOS: `sed -i '' 's/\r$//' room_booking.sh`). |
| `.sh` file does not run on Windows | Use Git Bash, not CMD or PowerShell. |
| `Invalid date (use YYYY-MM-DD)` | Enter dates like `2026-12-10`. |

---

## Upload to Your Own GitHub (Optional)

Create a new repository on GitHub, then run these commands inside the project folder:

```bash
git init
git add .
git commit -m "Simple room booking system"
git branch -M main
git remote add origin https://github.com/<your-username>/<repo-name>.git
git push -u origin main
```

Replace `<your-username>` and `<repo-name>` with your own details. After pushing, use your new repository link in the `git clone` command above.

---

## Author

**aycodekori** - [@aycodekori](https://github.com/aycodekori)

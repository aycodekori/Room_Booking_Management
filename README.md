# 🏨 Room Booking System

Bash দিয়ে বানানো একটি ছোট ও সহজ **Room Booking System**, যেটা Terminal-এ চলে।
Linux, macOS এবং Windows — তিনটাতেই চালানো যায়।

> Academic Project — **BUBT** (Bangladesh University of Business & Technology)

---

## 📌 এই প্রজেক্টে কী কী করা যায়

| # | কাজ | বিস্তারিত |
|---|-----|-----------|
| 1 | **Book room** | রুম, তারিখ, গেস্টের নাম ও ফোন দিলে বুকিং হয়। মোট টাকা নিজে হিসাব হয় (রাত × রেট) |
| 2 | **Cancel booking** | Booking ID দিলে বুকিং cancel হয় |
| 3 | **View bookings** | Booked আর Cancelled বুকিংয়ের তথ্য আলাদা করে দেখায় |

**Double booking বন্ধ:** একই রুমে একই সময়ের জন্য দুইবার বুকিং করা যায় না।

---

## 📁 ফাইল স্ট্রাকচার

```
Room_Booking_Management/
├── room_booking.sh     # পুরো প্রোগ্রাম
├── data/
│   ├── rooms.txt       # রুমের লিস্ট   (room|type|price)
│   └── bookings.txt    # প্রথম বুকিং করলে নিজে তৈরি হয়
├── .gitattributes
├── .gitignore
└── README.md
```

---

## ✅ কী কী লাগবে (Requirements)

| OS | যা লাগবে | ইনস্টল করা আছে কিনা দেখার কমান্ড |
|----|----------|----------------------------------|
| **Linux** | `bash` (আগে থেকেই থাকে), `git` / `unzip` | `git --version` |
| **macOS** | Terminal (আগে থেকেই থাকে), `git` | `git --version` |
| **Windows** | **Git for Windows** (এর সাথে *Git Bash* আসে) | Start Menu-তে "Git Bash" খুঁজুন |

> ⚠️ **Windows-এ** CMD বা PowerShell দিয়ে `.sh` ফাইল চলে না।
> **Git Bash** (সবচেয়ে সহজ) অথবা **WSL** ব্যবহার করতে হবে।

---

# 🚀 চালানোর নিয়ম (Step by Step)

প্রজেক্ট দুইভাবে নামানো যায়:

- **পদ্ধতি ১:** `git clone` দিয়ে
- **পদ্ধতি ২:** ZIP ফাইল দিয়ে

আপনার OS অনুযায়ী নিচের অংশ দেখুন।

---

## 🐧 Linux (Ubuntu / Debian / Fedora ...)

### পদ্ধতি ১: git clone দিয়ে

**Step 1 — Terminal খুলুন:** `Ctrl + Alt + T`

**Step 2 — Git ইনস্টল আছে কিনা দেখুন:**
```bash
git --version
```
না থাকলে ইনস্টল করুন:
```bash
sudo apt update
sudo apt install git -y          # Ubuntu / Debian
# sudo dnf install git -y        # Fedora
```

**Step 3 — প্রজেক্ট clone করুন:**
```bash
git clone https://github.com/aycodekori/Room_Booking_Management.git
```

**Step 4 — প্রজেক্ট ফোল্ডারে ঢুকুন:**
```bash
cd Room_Booking_Management
```

**Step 5 — প্রোগ্রাম চালান:**
```bash
bash room_booking.sh
```

### পদ্ধতি ২: ZIP ফাইল দিয়ে

**Step 1 —** ZIP ফাইলটা ডাউনলোড করুন (ধরি `Downloads` ফোল্ডারে আছে)।

**Step 2 — Terminal খুলুন এবং unzip ইনস্টল আছে কিনা দেখুন:**
```bash
sudo apt install unzip -y
```

**Step 3 — ZIP খুলুন:**
```bash
cd ~/Downloads
unzip Room_Booking_Management.zip
```
(অথবা ফাইল ম্যানেজারে ZIP-এ right click → **Extract Here**)

**Step 4 — ফোল্ডারে ঢুকুন:**
```bash
cd Room_Booking_Management
```

**Step 5 — চালান:**
```bash
bash room_booking.sh
```

---

## 🍎 macOS

### পদ্ধতি ১: git clone দিয়ে

**Step 1 — Terminal খুলুন:** `Cmd + Space` চাপুন → `Terminal` লিখে Enter।

**Step 2 — Git দেখুন:**
```bash
git --version
```
Git না থাকলে একটা পপআপ আসবে ("Install Command Line Developer Tools") — **Install** চাপুন, ইনস্টল শেষ হলে আবার কমান্ড দিন।

**Step 3 — Clone করুন:**
```bash
git clone https://github.com/aycodekori/Room_Booking_Management.git
```

**Step 4 — ফোল্ডারে ঢুকুন:**
```bash
cd Room_Booking_Management
```

**Step 5 — চালান:**
```bash
bash room_booking.sh
```

### পদ্ধতি ২: ZIP ফাইল দিয়ে

**Step 1 —** ZIP ফাইল ডাউনলোড করুন (সাধারণত `Downloads`-এ যায়)।

**Step 2 —** ZIP ফাইলে **double click** করুন, ফোল্ডার নিজে থেকে খুলে যাবে।

**Step 3 — Terminal খুলে ফোল্ডারে ঢুকুন:**
```bash
cd ~/Downloads/Room_Booking_Management
```
> ফোল্ডারের নাম আলাদা হলে (যেমন `Room_Booking_Management-main`) সেই নাম লিখুন।

**Step 4 — চালান:**
```bash
bash room_booking.sh
```

---

## 🪟 Windows

> Windows-এ আগে **Git for Windows** ইনস্টল করতে হবে। এতে **Git Bash** নামে একটা Terminal আসে, যেটা দিয়ে `.sh` ফাইল চলে।

### আগে একবার: Git for Windows ইনস্টল

1. https://git-scm.com/download/win এ যান, ডাউনলোড শুরু হবে।
2. ফাইলটা খুলে সব অপশনে **Next** চাপতে থাকুন (default ঠিক আছে), শেষে **Install**।
3. শেষ হলে Start Menu-তে **Git Bash** খুঁজলে পাবেন।

### পদ্ধতি ১: git clone দিয়ে

**Step 1 —** যেখানে প্রজেক্ট রাখতে চান সেই ফোল্ডারে (যেমন `Desktop`) গিয়ে খালি জায়গায় **right click → Git Bash Here**।

**Step 2 — Clone করুন:**
```bash
git clone https://github.com/aycodekori/Room_Booking_Management.git
```

**Step 3 — ফোল্ডারে ঢুকুন:**
```bash
cd Room_Booking_Management
```

**Step 4 — চালান:**
```bash
bash room_booking.sh
```

### পদ্ধতি ২: ZIP ফাইল দিয়ে

**Step 1 —** ZIP ফাইল ডাউনলোড করুন।

**Step 2 —** ZIP-এ **right click → Extract All… → Extract** (ZIP-এর ভেতর থেকেই চালাবেন না, আগে Extract করতে হবে)।

**Step 3 —** Extract হওয়া ফোল্ডারে ঢুকুন (যেখানে `room_booking.sh` ফাইলটা দেখা যায়), তারপর ফোল্ডারের ভেতরে খালি জায়গায় **right click → Git Bash Here**।

**Step 4 — চালান:**
```bash
bash room_booking.sh
```

### বিকল্প: WSL (Windows Subsystem for Linux)

WSL ইনস্টল করা থাকলে PowerShell-এ `wsl` লিখে Linux Terminal-এ ঢুকুন, তারপর উপরের **Linux** অংশের মতো একই ধাপ অনুসরণ করুন।

---

# 🎮 প্রোগ্রাম কীভাবে ব্যবহার করবেন

প্রোগ্রাম চালালে এই মেনু আসবে:

```
1) Book room   2) Cancel booking   3) View bookings   0) Exit
Choose:
```

### 1️⃣ রুম বুক করা

`1` লিখে Enter দিন, তারপর একে একে তথ্য দিন:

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

- তারিখ অবশ্যই `YYYY-MM-DD` ফরম্যাটে দিতে হবে।
- Check-out সবসময় Check-in-এর পরে হতে হবে।
- ওই সময়ে রুম আগে থেকে বুক থাকলে বুকিং হবে না।

### 2️⃣ বুকিং cancel করা

`2` লিখে Enter দিন, তারপর Booking ID দিন:

```
Booking ID: BK001
Booking BK001 cancelled.
```

### 3️⃣ বুকিং দেখা

`3` লিখে Enter দিন:

```
--- Booked ---
BK002 | Room 102 | Sadia (01811000002) | 2026-12-10 to 2026-12-13 | 4500 BDT
--- Cancelled ---
BK001 | Room 101 | Rahim (01711000001) | 2026-12-10 to 2026-12-12 | 3000 BDT
```

### 0️⃣ বের হওয়া

`0` লিখে Enter দিন।

---

## 🗂️ ডাটা ফরম্যাট

সব ডাটা সাধারণ টেক্সট ফাইলে থাকে, `|` দিয়ে আলাদা করা:

```
rooms.txt      room|type|price
bookings.txt   id|room|guest|phone|checkin|checkout|nights|total|status
```

**নতুন রুম যোগ করতে** `data/rooms.txt` ফাইল খুলে একটা নতুন লাইন লিখুন, যেমন:
```
401|Suite|10000
```

**সব বুকিং মুছে নতুন করে শুরু করতে** `data/bookings.txt` ফাইলটা ডিলিট করে দিন।

---

## 🛠️ সমস্যা হলে (Troubleshooting)

| সমস্যা | সমাধান |
|--------|--------|
| `git: command not found` | Git ইনস্টল করুন (উপরে Requirements দেখুন) |
| `No such file or directory` | ঠিক ফোল্ডারে আছেন কিনা দেখুন: `pwd` ও `ls` দিয়ে `room_booking.sh` আছে কিনা চেক করুন |
| `Permission denied` | `bash room_booking.sh` দিয়ে চালান (শুধু `./room_booking.sh` না) |
| `bad interpreter` বা `\r` সংক্রান্ত error (Windows থেকে আসা ফাইলে) | চালান: `sed -i 's/\r$//' room_booking.sh` (macOS-এ: `sed -i '' 's/\r$//' room_booking.sh`) |
| Windows-এ `.sh` চলছে না | CMD/PowerShell না, **Git Bash** ব্যবহার করুন |
| `Invalid date (use YYYY-MM-DD)` | তারিখ `2026-12-10` এই ফরম্যাটে লিখুন |

---

## ⬆️ নিজের GitHub-এ আপলোড করা (ঐচ্ছিক)

নিজের GitHub অ্যাকাউন্টে নতুন repository বানিয়ে প্রজেক্ট ফোল্ডারের ভেতর থেকে:

```bash
git init
git add .
git commit -m "Simple room booking system"
git branch -M main
git remote add origin https://github.com/<your-username>/<repo-name>.git
git push -u origin main
```

> `<your-username>` ও `<repo-name>` নিজের তথ্য দিয়ে বদলে নিন।
> এরপর clone করার সময় উপরের `git clone` লিংকের জায়গায় আপনার নতুন লিংক ব্যবহার করবেন।

---

## 👤 Author

**aycodekori** — [@aycodekori](https://github.com/aycodekori)

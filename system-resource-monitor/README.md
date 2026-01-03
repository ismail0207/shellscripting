# 🖥️ System Resource Usage Monitor (Bash Script)

A **Bash script** that continuously monitors system resource usage (CPU, Memory, and Disk) and provides **real-time alerts** when usage exceeds predefined thresholds.

This project was **originally created by LabEx**, and I learned and was inspired by it as part of my hands-on **Linux system monitoring and observability practice**.

---

## ⚙️ Features

✅ Real-time monitoring of CPU, memory, and disk usage  
✅ Threshold-based alerts displayed in red for visibility  
✅ Auto-refresh summary display for quick health overview  
✅ Lightweight and fully terminal-based — no dependencies  

---

## 🧩 How It Works

1. The script defines thresholds:
   ```bash
   CPU_THRESHOLD=80
   MEMORY_THRESHOLD=80
   DISK_THRESHOLD=80
   ```
2. It uses common Linux utilities:
- ```top``` → CPU usage
- ```free``` → Memory usage
- ```df``` → Disk usage
3. The ```send_alert()``` function highlights alerts in red when thresholds are exceeded.
4. The screen refreshes every 2 seconds with updated stats.

---

## 🧠 Example Output

```
------------------------------
Resource Usage of dev-machine:
------------------------------
CPU       : 45%
Memory    : 72%
Disk      : 69%
------------------------------

ALERT: CPU usage exceeded threshold! Current value: 82%
ALERT: Memory usage exceeded threshold! Current value: 84%
```

---

## 🛠️ Prerequisites

The following commands must be available on your system (preinstalled on most Linux distros):

- ```bash```
- ```top```
- ```awk```
- ```df```
- ```free```
- ```tput```

---

## 🚀 How to Run

Clone this repository:

```bash
git clone https://github.com/<your-username>/system-resource-monitor.git
```


Navigate to the project folder:
```bash
cd system-resource-monitor
```

Make the script executable:
```bash
chmod +x resource_monitor.sh
```

Run the script:
```bash
./resource_monitor.sh
```
---

## ⚙️ Customization

You can modify the threshold values as per your requirements:

```bash
CPU_THRESHOLD=90
MEMORY_THRESHOLD=85
DISK_THRESHOLD=80
```

For advanced use, you can also:

- Add email/SMS notifications in send_alert()
- Log output to a file for historical data
- Integrate with cron jobs for scheduled monitoring

## 📚 Key Learnings

Through this project, I learned:

- How to monitor system resource utilization using Linux commands
- How to parse and calculate usage using awk and shell arithmetic
- How to apply control structures and loops in Bash
- How to colorize output using tput for better terminal visualization
- How to build continuous monitoring logic in shell scripts

---

## 🙏 Credits

This project was originally created by LabEx.
I completed this as part of my learning journey to understand system resource monitoring and observability in Linux.

All credit for the original project idea and structure goes to LabEx — I simply learned, explored, and enhanced my understanding from it.

---

## 🏁 Final Thoughts

This System Resource Usage Monitor is an excellent foundation for understanding how professional observability tools like Prometheus, Datadog, and Dynatrace work at their core — through metrics collection, threshold evaluation, and alerting mechanisms.

A great hands-on starting point for SREs, DevOps engineers, and Linux learners 🚀

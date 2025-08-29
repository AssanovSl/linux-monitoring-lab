#!/bin/bash
sudo mkdir -p /var/www/html && sudo touch /var/www/html/metrics.html
metrics_file="/var/www/html/metrics"

while true; do
    # Сбор метрик
    cpu_load=$(awk '{print $1}' /proc/loadavg)
    memory_total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
    memory_free=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
    disk_total=$(df / --block-size=1K | tail -1 | awk '{print $2}')
    disk_use=$(df / --block-size=1K | tail -1 | awk '{print $3}')

cat <<EOF > "$metrics_file"
# HELP system_cpu_load_1m 1-minute CPU load average
# TYPE system_cpu_load_1m gauge
system_cpu_load_1m $cpu_load

# HELP system_memory_total_kb Total memory in KB
# TYPE system_memory_total_kb gauge
system_memory_total_kb $memory_total

# HELP system_memory_free_kb Free memory in KB
# TYPE system_memory_free_kb gauge
system_memory_free_kb $memory_free

# HELP system_disk_total_kb Total disk space in KB
# TYPE system_disk_total_kb gauge
system_disk_total_kb $disk_total

# HELP system_disk_used_kb Used disk space in KB
# TYPE system_disk_used_kb gauge
system_disk_used_kb $disk_use
EOF
echo "working.."
    sleep 3
done
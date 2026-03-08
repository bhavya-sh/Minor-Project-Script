#! /bin/bash

LOGFILE="/var/log/system_performance.log"
INTERVAL=6 # 6s interval in generating reports

log_cpu_usage()
{
    echo "CPU Usage:" >> $LOGFILE
    top -b -n1 | grep "Cpu(s)" | awk '{print "CPU Load: " $2 "%"}' >> $LOGFILE
}

log_memory_usage()
{
    echo "Memory Usage:" >> $LOGFILE
    free -m | awk 'NR==2{printf "Memory Usage: %s/%sMB (%.2f%%)\n", $3, $2, $3*100/$2 }' >> $LOGFILE

}

generate_report()
{
    echo "=============================" >> $LOGFILE
    echo "System Performance Report - $(date)" >> $LOGFILE
    echo "=============================" >> $LOGFILE
    log_cpu_usage
    log_memory_usage
    echo "=============================" >> $LOGFILE
    echo "" >> $LOGFILE
}

echo "Starting system performance monitoring. Reports will be generated every $INTERVAL seconds."
echo "Logs are saved to $LOGFILE"

while true ; do
    generate_report
    sleep $INTERVAL
done




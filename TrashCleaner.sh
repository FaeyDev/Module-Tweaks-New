# Trash cleaner
rm -rf /data/resource-cache/*
rm -rf /cache/*
rm -rf /data/dalvik-cache/*
rm -rf /data/cache/*
rm -rf /data/data/*/cache/*
rm -rf /data/data/*/code_cache/*
rm -rf /data/vendor/thermal/*
rm -rf /data/vendor/wlan_logs
rm -rf /data/anr/*
rm -rf /data/log_other_mode/*
rm -rf /cache/*.tmp
rm -rf /dev/log/*
rm -rf /data/tombstones/*
rm -rf /data/system/dropbox/*
rm -rf /data/log/*
rm -rf /sys/kernel/debug/*
rm -rf /dev/log/main
rm -rf /data/system/package_cache/*
rm -rf /data/media/0/mtklog
rm -rf /data/media/0/MIUI/.debug_log
rm -rf /data/media/0/MIUI/BugReportCache
rm -rf /data/media/0/Android/data/*/cache/*
rm -rf /data/media/0/Android/data/*/code_cache/*
find /data/media/0 -type d -empty  -exec rm -rf {} +
for i in "$(find /data -type f -name '*shader*')"; do
 rm -f $i
done

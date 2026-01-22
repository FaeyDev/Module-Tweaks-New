MODDIR=${0%/*}
write() {
	# Bail out if file does not exist
	[[ ! -f "$1" ]] && return 1
	
	# Make file writable in case it is not already
	chmod +w "$1" 2> /dev/null

	# Write the new value and bail if there's an error
	if ! echo "$2" > "$1" 2> /dev/null
	then
		echo "Failed: $1 → $2"
		return 1
	fi
}

RD="$RANDOM"
while true; do
echo > /sdcard/$RD
if [ -e /sdcard/$RD ];then
rm -fr /sdcard/$RD
break
else
sleep 2
fi

#Turn off proxy setting 
su -c "settings put global http_proxy_port 0"

# Xóa tất cả các tệp GMS
su -c "cd /data/data && find . -type f -name '*gms*' | xargs rm -rf"

# This script will remove all GMS files from the device.
#Find all GMS files
for file in $(find /data/data -type f -name '*gms*'); do
  rm -f $file
  done
  
# Delete all junk files
find /data/data -type f \( -name "*.tmp" -o -name "*.log" -o -name "*.txt" \) -exec rm -f {} \;

# Clear cache of all apps
for package in $(pm list packages -f | grep -v '^package:' | grep -v '^android$'); do
  pm clear $package
done

# Clear cache of recently installed apps within 24 hours
installed_date=$(pm get-install-time $package)
if [ $(($(date +%s) - $installed_date)) -lt 86400 ]; then
  pm clear $package
fi

# Clear cache of running apps
if [ $(pidof $package) ]; then
  pm clear $package
fi
  
su -c pm uninstall --user 0 disable com.android.stk
su -c pm uninstall --user 0 com.android.printspooler
su -c pm uninstall --user 0 com.google.android.apps.restore
su -c pm uninstall --user 0 com.android.wallpaper.livepicker
su -c pm uninstall --user 0 com.google.android.partnersetup
su -c pm uninstall --user 0 com.google.android.feedback
su -c pm uninstall --user 0 com.google.android.pixel.setupwizard
su -c pm uninstall --user 0 com.google.android.printservice.recommendation
su -c pm uninstall --user 0 com.android.bookmarkprovider
su -c pm uninstall --user 0 com.android.emergency
su -c pm uninstall --user 0 com.android.cellbroadcastservice
su -c pm uninstall --user 0 com.android.cellbroadcastreceiver
su -c pm uninstall --user 0 com.google.android.onetimeinitializer
su -c pm uninstall --user 0 com.google.android.setupwizard
su -c pm uninstall --user 0 com.android.egg
su -c pm uninstall --user 0 com.google.android.tag
su -c pm uninstall --user 0 com.tencent.soter.soterserver
su -c pm uninstall --user 0 com.android.bips
su -c pm uninstall --user 0 com.android.traceur

#Close log
su -c "killall logd"
su -c "killall tcpdump"
su -c "killall cnss_diag"
su -c "killall statsd"
su -c "killall traced"

# GMS killer 
busybox killall -9 com.google.process.gapps
busybox killall -9 com.google.android.gsf
busybox killall -9 com.google.android.gsf.persistent
busybox killall -9 com.google.android.gms 

#Drop caches
rm -rf /data/media/0/Android/data/*/cache/*
rm -rf /data/data/*/cache
rm -rf /data/data/*/*cache
rm -rf /data/data/*/*cache*
rm -rf /data/data/*/cache*
rm -rf /data/data/*/code_cache
rm -rf /data/data/*/code_cache*
rm -rf /data/data/*/*code_cache
rm -rf /data/data/*/*code_cache*
rm -rf /data/data/*/app_ads_cache
rm -rf /data/media/0/Android/data/*/cache*/*
rm -rf /data/media/0/Android/data/*/*cache/*
rm -rf /data/media/0/Android/data/*/*cache*/*
rm -rf /data_mirror/data_ce/null/0/*/cache
rm -rf /data_mirror/data_ce/null/0/*/cache*
rm -rf /data_mirror/data_ce/null/0/*/*cache*
rm -rf /data_mirror/data_ce/null/0/*/cache*
rm -rf /data_mirror/data_de/null/0/*/cache
rm -rf /data_mirror/data_de/null/0/*/cache*
rm -rf /data_mirror/data_de/null/0/*/*cache*
rm -rf /data_mirror/data_de/null/0/*/cache*
rm -rf /data_mirror/data_ce/null/0/*/cache_code
rm -rf /data_mirror/data_ce/null/0/*/cache_code*
rm -rf /data_mirror/data_ce/null/0/*/*cache_code*
rm -rf /data_mirror/data_ce/null/0/*/cache_code*
rm -rf /data_mirror/data_de/null/0/*/cache_code
rm -rf /data_mirror/data_de/null/0/*/cache_code*
rm -rf /data_mirror/data_de/null/0/*/*cache_code*
rm -rf /data_mirror/data_de/null/0/*/cache_code*

rm -rf /storage/emulated/0/Android/*/.nomedia
rm -rf /data/vendor/charge_logger/*
rm -rf /data/data/*.txt
rm -rf /data/log/*.log
rm -rf /data/log/*.txt
rm -rf /data/mlog/*
rm -rf /data/resource-cache/*
rm -rf /data/vendor/wlan_logs
rm -rf /data/vendor/thermal/config
rm -rf /data/vendor/thermal/thermal.dump
rm -rf /data/vendor/thermal/last_thermal.dump
rm -rf /data/vendor/thermal/thermal_history.dump
rm -rf /data/vendor/thermal/thermal_history_last.dump
rm -rf /data/*.log
rm -rf /data/data/*.log
rm -rf /cache/*
rm -rf /data/*.txt
rm -rf /dev/log/main
rm -rf /data/dalvik-cache
rm -rf /data/anr/*
rm -rf /dev/log/*
rm -rf /data/tombstones/*
rm -rf /data/log_other_mode/*
rm -rf /data/system/dropbox/*
rm -rf /data/system/usagestats/*
rm -rf /data/system/*.log
rm -rf /data/system/*.txt
rm -rf /data/system/shared_prefs/*
rm -rf /data/log/*
rm -rf /data/cache/*
rm -rf /data/backup/*
rm -rf /sys/kernel/debug/*
rm -rf /data/local/*
rm -rf /data/media/0/mtklog
rm -rf /data/media/0/MIUI/Gallery
rm -rf /data/media/0/MIUI/.debug_log
rm -rf /data/media/0/MIUI/BugReportCache
rm -rf /data/media/0/ramdump
rm -rf /data/media/0/UnityAdsVideoCache
rm -rf /data/media/0/*.log
rm -rf /data/media/0/*.CHK
rm -rf /data/media/0/duilite
rm -rf /data/media/0/DkMiBrowserDemo
rm -rf /data/media/0/.xlDownload
rm -rf /data/media/0/LOST.DIR
rm -rf /data/media/0/found000
rm -rf /data/media/0/LazyList
rm -rf /data/media/0/albumthumbs
rm -rf /data/media/0/kunlun
rm -rf /data/media/0/.CacheOfEUI
rm -rf /data/media/0/.bstats
rm -rf /data/media/0/.taobao
rm -rf /data/media/0/Backucup
rm -rf /data/media/0/MIUI/debug_log
rm -rf /data/system/package_cache/*
rm -rf /storage/emulated/0/*/.thumbnails
rm -rf /data/logger/*
rm -rf /sdcard/bugreports/*
rm -rf /data/magisk_backup_*
rm -rf /storage/emulated/0/Android/data/*/cache/*
rm -rf /data/system_ce/0/recent_tasks/*
rm -rf /data/system/cache/*
rm -rf /data/vendor/cache/*
rm -rf /data/misc/cache/*
rm -rf /data/data/com.miui.yellowpage/*
rm -rf /data/data/com.google.android.gms/app_dg_cache/*
rm -rf /data/vendor/dropbox/*
rm -rf /data/misc/dropbox/*
rm -rf /data/app/preinstall_history/*
rm -rf /data/system/tombstones/*
rm -rf /data/vendor/tombstones/*
rm -rf /data/misc/tombstones/*
rm -rf /data/system_ce/0/recent_*/*
rm -rf /data/system/trace/*
rm -rf /data/vendor/trace/*
rm -rf /data/misc/trace/*
rm -rf /data/system/stats*/*
rm -rf /data/vendor/stats*/*
rm -rf /data/misc/stats*/*
rm -rf /data/system/*stats/*
rm -rf /data/vendor/*stats/*
rm -rf /data/misc/*stats/*
rm -rf /data/system/bootstat/*
rm -rf /data/system/boottrace/*
rm -rf /data/vendor/bootstat/*
rm -rf /data/vendor/boottrace/*
rm -rf /data/misc/bootstat/*
rm -rf /data/misc/boottrace/*
rm -rf /data/vendor/*_log/*
rm -rf /data/misc/*_log/*
rm -rf /data/system/*_logs/*
rm -rf /data/vendor/*_logs/*
rm -rf /data/misc/*_logs/*
rm -rf /data/system/*_logger/*
rm -rf /data/vendor/*_logger/*
rm -rf /data/misc/*_logger/*
rm -rf /data/traces/*
rm -rf /data/logger*/*
rm -rf /data/*logger/*
rm -rf `find /data/* -name "*.bak"`
rm -rf `find /data/app/* -name "*.art"`

# Xóa tất cả các bộ đệm
sync
echo "3" > /proc/sys/vm/drop_caches
am kill-all

#Clean Mobile Legends caches 
find /data/data/com.mobile.legends/cache/* -mtime +1 -delete
find /data/media/0/Android/data/com.mobile.legends/cache/* -mtime +1 -delete
am kill-all

# Mobile Legends VNG 
find /data/data/com.vng.mbbvn/cache/* -mtime +1 -delete
find /data/media/0/Android/data/com.vng.mbbvn/cache/* -mtime +1 -delete
am kill-all

exit 0
#!/system/bin/sh

# Set the module directory
MODDIR=${0%/*}

# Write a value to a file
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

# Stop Dump & Diag
su -c "stop tcpdump vendor.tcpdump vendor_tcpdump cnss_diag vendor.cnss_diag"

# Low Latency Wi-Fi
su -c "cmd wifi force-low-latency-mode enabled"

# Clear Wifi Logs
rm -rf /data/vendor/wlan_logs
touch /data/vendor/wlan_logs
chmod 000 /data/vendor/wlan_logs

# Disable qcom_rx_wakelock
directory="/vendor/etc/wifi/"
search_file="WCNSS_qcom_cfg.ini"
insert_content="# disable qcom_rx_wakelock\nrx_wakelock_timeout=0\n"
save_directory="$MODDIR/system"
target_file=$(find "$directory" -name "$search_file")

if [ -z "$target_file" ]; then
  exit
else
  file_directory=$(dirname "$target_file")
  save_file_directory="$save_directory${file_directory#$directory}"
  mkdir -p "$save_file_directory"
  save_file="$save_file_directory/${target_file##*/}"
  cp "$target_file" "$save_file.tmp"
  awk -v content="$insert_content" '/^END$/ && !flag {print content; flag=1} 1' "$save_file.tmp" > "$save_file"
  rm "$save_file.tmp"
fi

# Migrate WCNSS_qcom_cfg.ini files
if [ -x "(whichmagisk)"];thenMIRRORPATH=(magisk --path)/.magisk/mirror
else
unset MIRRORPATH
fi

array=$(find /system /vendor /product /system_ext -name WCNSS_qcom_cfg.ini)
for CFG in $array; do
  if [ -f $CFG ] && [ ! -L $CFG ]; then
    SELECTPATH=$CFG
    mkdir -p dirname $MODPATH$CFG
    ui_print "- Migrating $MIRRORPATH$SELECTPATH"
    cp -af $MIRRORPATH$SELECTPATH $MODPATH$SELECTPATH
    ui_print "- Starting modifiy"
    sed -i '/gChannelBondingMode24GHz=/d;/gChannelBondingMode5GHz=/d;/gForce1x1Exception=/d;/sae_enabled=/d;/gEnablefwlog=/d;/gEnablePacketLog=/d;/gEnableSNRMonitoring=/d;/gEnableNUDTracking=/d;/gEnableLogp=/d;/nrx_wakelock_timeout=/d;/gFwDebugLogLevel=/d;/gFwDebugModuleLoglevel=/d;s/^END$/gChannelBondingMode24GHz=1\ngChannelBondingMode5GHz=1\ngForce1x1Exception=0\nsae_enabled=1\ngEnablefwlog=0\ngEnablePacketLog=0\ngEnableSNRMonitoring=0\ngEnableNUDTracking=0\ngEnableLogp=0\nnrx_wakelock_timeout=0\nEND/g' $MODPATH$SELECTPATH
  fi

# Move all files to system directory
mkdir -p $MODPATH/system
mv -f $MODPATH/vendor $MODPATH/system/vendor
mv -f $MODPATH/product $MODPATH/system/product
mv -f $MODPATH/system_ext $MODPATH/system/system_ext

set -e

echo "su -c 'pm compile --compile-layouts -a'" >> service.sh
echo "su -c 'cmd package bg-dexopt-job'" >> service.sh

# Enable 64-bit dex2oat.
echo "dalvik.vm.dex2oat64.enabled=true" > /system/properties

# Enable secondary dexopt.
echo "dalvik.vm.dexopt.secondary=true" > /system/properties

# Set background dexopt to speed.
echo "pm.dexopt.bg-dexopt=speed" > /system/properties

# Set install dexopt to speed-profile.
echo "pm.dexopt.install=speed-profile" > /system/properties

# Make the changes persistent.
chown root:root /system/properties
chmod 644 /system/properties

# Tắt animation boot
debug.sf.nobootanimation=1

# Tăng tốc độ khởi động
ro.config.hw_quickpoweron=true
boot.fps=1

# Tắt chế độ hibernate khi tắt máy
persist.sys.shutdown.mode=shutdown

# Xóa các tài sản có thể xóa khi tắt máy
persist.sys.purgeable_assets=1

# Tắt hiển thị tiến trình khi khởi động thiết bị
ro.sys.fw.show_progress=false

#Tắt ngay lập tức sau khi bạn nhấn nút nguồn.
persist.sys.shutdown.waittime=0

#Ngăn thiết bị tự động khởi động lại sau khi gặp sự cố.
persist.sys.shutdown.poweroff_after_crash=0 
#!/system/bin/sh

# Apps banking/DRM target
banking_apps="com.android.vending com.example.bankingapp com.payments.drmapp"

# Fungsi hide root & Magisk untuk app tertentu
hide_app() {
    app=$1
    magiskhide --add $app
}

# Auto-detect apps baru menggunakan pm list packages setiap kali ada perubahan
while true; do
    current_apps=$(pm list packages)
    for app in $banking_apps; do
        echo "$current_apps" | grep -q $app
        if [ $? -eq 0 ]; then
            hide_app $app
        fi
    done

    # Hide root binaries sementara untuk semua app yang berjalan
    binaries="/sbin/su /system/xbin/su /system/bin/su /data/adb/magisk/su /system/bin/busybox"
    for bin in $binaries; do
        [ -f $bin ] && chmod 000 $bin
    done

    # Tunggu 30 detik sebelum cek lagi
    sleep 30
done

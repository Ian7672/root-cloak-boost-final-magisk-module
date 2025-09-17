#!/system/bin/sh

# SafetyNet Boost Props (runtime)
props_to_patch=(
    "ro.debuggable=0"
    "ro.secure=1"
    "ro.build.tags=release-keys"
    "ro.build.type=user"
    "ro.boot.verifiedbootstate=green"
    "ro.boot.flash.locked=1"
    "ro.build.selinux=1"
)

for prop in "${props_to_patch[@]}"; do
  key="${prop%%=*}"
  value="${prop#*=}"
  resetprop -nv $key $value
done

# Hapus traces Magisk sementara
resetprop -nv ro.magisk.version 0
resetprop -nv ro.magisk.hide 1

# Start background service untuk auto-hide apps
sh /data/adb/modules/RootCloakBoostFinal/common/service.sh &

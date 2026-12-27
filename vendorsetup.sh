#
# Авторские права (C) 2022 принадлежат проекту OrangeFox Recovery
#
# Лицензия Apache версии 2.0 (далее — «Лицензия»);
# вы можете использовать этот файл только в соответствии с Лицензией.
# Вы можете получить копию Лицензии по адресу
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Если иное не требуется применимым законодательством или не согласовано в письменной форме, программное обеспечение
# распространяется в соответствии с Лицензией на условиях «КАК ЕСТЬ»,
# БЕЗ КАКИХ-ЛИБО ГАРАНТИЙ ИЛИ УСЛОВИЙ, явных или подразумеваемых.
# См. Лицензию для получения информации о конкретных разрешениях и
# ограничениях в соответствии с Лицензией.
#

FDEVICE="INFINIX-X6833B"
#set -o xtrace

fox_get_target_device() {
local chkdev=$(echo "$BASH_SOURCE" | grep -w $FDEVICE)
 if [ -n "$chkdev" ]; then
 FOX_BUILD_DEVICE="$FDEVICE"
 else
 chkdev=$(set | grep BASH_ARGV | grep -w $FDEVICE)
 [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
 fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
 fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
export TARGET_DEVICE_ALT="INFINIX-X6833B"
export FOX_AB_DEVICE=1
export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"
export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_QUICK_BACKUP_LIST="/boot;/data;/nvram;/proinfo;"
export FOX_DELETE_AROMAFM=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1

# Двоичные файлы OFR
export FOX_USE_BASH_SHELL=1
export FOX_USE_NANO_EDITOR=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_USE_XZ_UTILS=1
export FOX_ASH_IS_BASH=1
export OF_ENABLE_LPTOOLS=1

#Фонарик не работает 
# export OF_FL_PATH1=/sys/devices/virtual/torch/torch/torch_level

# OTA
export OF_KEEP_DM_VERITY=1
export OF_FIX_OTA_UPDATE_MANUAL_FLASH_ERROR=1
export OF_DISABLE_MIUI_OTA_BY_DEFAULT=1

# Настройки R12.1
export FOX_MAINTAINER_PATCH_VERSION=$(date +%y%m%d)
export FOX_BUILD_TYPE="unofficial"
export OF_MAINTAINER="Aleksey2021"

# Строка состояния
# export OF_SCREEN_H=2400

# Необходимо для расшифровки большинства ПЗУ laurel_sprout
export OF_FIX_DECRYPTION_ON_DATA_MEDIA=1

# посмотрим, какие у нас переменные сборки
if [ -n "$FOX_BUILD_LOG_FILE" -a -f "$FOX_BUILD_LOG_FILE" ]; then
 export | grep "FOX" >> $FOX_BUILD_LOG_FILE
 export | grep "OF_" >> $FOX_BUILD_LOG_FILE
 export | grep "TARGET_" >> $FOX_BUILD_LOG_FILE
 export | grep "TW_" >> $FOX_BUILD_LOG_FILE
 fi
fi

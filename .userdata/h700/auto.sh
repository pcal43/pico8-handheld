#!/bin/sh

test -f "$SDCARD_PATH/Tools/$PLATFORM/Syncthing.pak/bin/on-boot" && "$SDCARD_PATH/Tools/$PLATFORM/Syncthing.pak/bin/on-boot" # Syncthing.pak-on-boot



# CUSTOM: Run the piko-pak launcher with the fake 'splore' rom.
# Also ooverride the pico-pak launch behavior to suppress the warning about
# not having wifi.  wifi is not going to be running before we get here on
# boot and the warning is annyoing.

LAUNCHER="$SDCARD_PATH/Emus/h700/PICO.pak/launch.sh"
SPLORE_ROM="$SDCARD_PATH/Roms/Library (PICO)/Pico-8/Splore.p8"

PICO_PAK_SOURCE_ONLY=1 sh -c '
        . "$0"
        unset PICO_PAK_SOURCE_ONLY

        # Disable the Splore connectivity check
        verify_splore_connection() {
            return 0
        }

        # Run the normal PICO-8 launcher
        main "$1"
    ' "$LAUNCHER" "$SPLORE_ROM"

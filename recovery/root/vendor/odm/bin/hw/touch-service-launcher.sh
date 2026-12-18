#!/system/bin/sh
# Select the correct touch HAL service binary based on device model
MODEL=$(getprop ro.product.model)
PRJNAME=$(getprop ro.boot.prjname)
case "$PRJNAME" in
    24924)
        # SM87XX (Novatek NT36536)
        exec /odm/bin/hw/vendor-oplus-hardware-touch-V2-service "$@"
        ;;
    *)
        case "$MODEL" in
            PLQ110)
                # Ace 6 (ktm/tianma)
                exec /odm/bin/hw/vendor.oplus.hardware.touch.V2-hbp5-service "$@"
                ;;
            *)
                # Turbo 6 (vw/BOE) and other devices
                exec /odm/bin/hw/vendor-oplus-hardware-touch-V2-hbp5-service "$@"
                ;;
        esac
        ;;
esac

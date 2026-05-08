#BT
ifeq ($(BOARD_HAVE_QTI_BCS), true)
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.bluetooth_le.channel_sounding.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.channel_sounding.xml
endif

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml

ifeq ($(TARGET_BOARD_PLATFORM), msmnile) # msmnile specific defines
ifeq ($(TARGET_BOARD_TYPE), auto)
PRODUCT_PROPERTY_OVERRIDES += vendor.qcom.bluetooth.soc=rome
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=rome
else
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac-aptxadaptive
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=true
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=false
endif
endif

ifeq ($(TARGET_BOARD_PLATFORM), sdm845) # SDM845 specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=true
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=false
endif


ifeq ($(TARGET_BOARD_PLATFORM), sdmshrike)  # Poipu/8195 specific defines
ifeq ($(TARGET_BOARD_TYPE), auto)
PRODUCT_PROPERTY_OVERRIDES += vendor.qcom.bluetooth.soc=rome
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=rome
endif
endif

ifeq ($(TARGET_BOARD_PLATFORM), sm6150)  # Talos/sm6150 specific defines
ifeq ($(TARGET_BOARD_TYPE), auto)
PRODUCT_PROPERTY_OVERRIDES += vendor.qcom.bluetooth.soc=rome
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=rome
else
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=true
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=false
endif
endif

ifeq ($(TARGET_BOARD_PLATFORM), sdm710)  # sdm710/Warlock specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=true
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), kona)  # kona/sm8250 specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=hastings
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac-aptxadaptiver2
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#A2dp Multicast support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_mcast_test.enabled=false
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=false
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
endif

ifeq ($(TARGET_BOARD_PLATFORM), lahaina) # lahaina specific defines
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac-aptxadaptiver2
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#A2dp Multicast support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_mcast_test.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=true
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
#disable BT Config store
PRODUCT_PROPERTY_OVERRIDES +=  ro.vendor.bluetooth.btconfigstore=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), taro) # waipio specific defines
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac-aptxadaptiver2
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#A2dp Multicast support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_mcast_test.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=true
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
endif

ifeq ($(TARGET_BOARD_PLATFORM), kalama) # kailua specific defines
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac-aptxadaptiver2
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#A2dp Multicast support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_mcast_test.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=true
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
#Lossless over Aptx Adaptive LE support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.lossless_aptx_adaptive_le.enabled=false
#Basic Audio Profile (BAP) broadcast assist role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.assist.enabled=true
#Basic Audio Profile (BAP) broadcast source role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.source.enabled=true
#Basic Audio Profile (BAP) unicast client role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.unicast.client.enabled=true
#Volume Control Profile (VCP) controller role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.vcp.controller.enabled=true
#Coordinated Set Identification Profile (CSIP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.csip.set_coordinator.enabled=true
#Media Control Profile (MCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.mcp.server.enabled=true
#Media Control Profile (CCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.ccp.server.enabled=true
#Hearing Aid Profile (HAP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.hap.client.enabled=true
endif

ifeq ($(TARGET_BOARD_PLATFORM), pineapple) # lanai specific defines
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac-aptxadaptiver2
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#A2dp Multicast support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_mcast_test.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=true
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
#Lossless over Aptx Adaptive LE support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.lossless_aptx_adaptive_le.enabled=true
#Basic Audio Profile (BAP) broadcast assist role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.assist.enabled=true
#Basic Audio Profile (BAP) broadcast source role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.source.enabled=true
#Basic Audio Profile (BAP) unicast client role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.unicast.client.enabled=true
#Volume Control Profile (VCP) controller role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.vcp.controller.enabled=true
#Coordinated Set Identification Profile (CSIP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.csip.set_coordinator.enabled=true
#Media Control Profile (MCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.mcp.server.enabled=true
#Media Control Profile (CCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.ccp.server.enabled=true
#Hearing Aid Profile (HAP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.hap.client.enabled=true
#DUAL Mode Transport support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.dualmode_transport_support=true
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=true
endif

ifeq ($(TARGET_BOARD_PLATFORM), sun) # pakala specific defines
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=true
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
#Lossless over Aptx Adaptive LE support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.lossless_aptx_adaptive_le.enabled=true
#Basic Audio Profile (BAP) broadcast assist role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.assist.enabled=true
#Basic Audio Profile (BAP) broadcast source role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.source.enabled=true
#Basic Audio Profile (BAP) unicast client role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.unicast.client.enabled=true
#Volume Control Profile (VCP) controller role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.vcp.controller.enabled=true
#Coordinated Set Identification Profile (CSIP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.csip.set_coordinator.enabled=true
#Media Control Profile (MCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.mcp.server.enabled=true
#Media Control Profile (CCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.ccp.server.enabled=true
#Hearing Aid Profile (HAP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.hap.client.enabled=true
#DUAL Mode Transport support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.dualmode_transport_support=true
#Leaudio_offload
PRODUCT_PROPERTY_OVERRIDES += persist.bluetooth.leaudio_offload.disabled=false
#disable BT Config store
PRODUCT_PROPERTY_OVERRIDES +=  ro.vendor.bluetooth.btconfigstore=false
#FMD default Header Value
#length of Header(1B), Remaining Bytes are Data of Header
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.fmd_header=8:02:01:06:18:16:AA:FE:40
#AdvInterval(2B),KeyDataTimeout(4B),TxPwr(1B),AdvKeyDataSize(1B),RestartKeys(1B)
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.fmd_config_info=80:0C:60:90:0F:00:00:14:01
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=true
endif

ifeq ($(TARGET_BOARD_PLATFORM), canoe) # Kaanapali specific defines
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=true
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
#Lossless over Aptx Adaptive LE support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.lossless_aptx_adaptive_le.enabled=true
#Basic Audio Profile (BAP) broadcast assist role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.assist.enabled=true
#Basic Audio Profile (BAP) broadcast source role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.source.enabled=true
#Basic Audio Profile (BAP) unicast client role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.unicast.client.enabled=true
#Volume Control Profile (VCP) controller role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.vcp.controller.enabled=true
#Coordinated Set Identification Profile (CSIP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.csip.set_coordinator.enabled=true
#Media Control Profile (MCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.mcp.server.enabled=true
#Media Control Profile (CCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.ccp.server.enabled=true
#Hearing Aid Profile (HAP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.hap.client.enabled=true
#DUAL Mode Transport support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.dualmode_transport_support=true
#Leaudio_offload
PRODUCT_PROPERTY_OVERRIDES += persist.bluetooth.leaudio_offload.disabled=false
#disable BT Config store
PRODUCT_PROPERTY_OVERRIDES +=  ro.vendor.bluetooth.btconfigstore=false
#FMD default Header Value
#length of Header(1B), Remaining Bytes are Data of Header
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.fmd_header=8:02:01:06:18:16:AA:FE:40
#AdvInterval(2B),KeyDataTimeout(4B),TxPwr(1B),AdvKeyDataSize(1B),RestartKeys(1B)
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.fmd_config_info=80:0C:60:90:0F:00:00:14:01
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=true
#Enable LeAudio Extension
PRODUCT_PROPERTY_OVERRIDES += bluetooth.core.le_audio.codec_extension_aidl.enabled=true
#Enable VSC Extension
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.vsc_enabled=true
#Enable A2DP Extension
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_codec_extensibility=true
#Xdump support over netlink socket
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.qcom.bluetooth.nl_xdump.supported=true
#DUAL SCO Support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.dual_sco_enabled=true
endif

ifeq ($(TARGET_BOARD_PLATFORM), chora) # Skyros specific defines
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=true
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
#Lossless over Aptx Adaptive LE support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.lossless_aptx_adaptive_le.enabled=true
#Basic Audio Profile (BAP) broadcast assist role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.assist.enabled=true
#Basic Audio Profile (BAP) broadcast source role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.source.enabled=true
#Basic Audio Profile (BAP) unicast client role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.unicast.client.enabled=true
#Volume Control Profile (VCP) controller role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.vcp.controller.enabled=true
#Coordinated Set Identification Profile (CSIP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.csip.set_coordinator.enabled=true
#Media Control Profile (MCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.mcp.server.enabled=true
#Media Control Profile (CCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.ccp.server.enabled=true
#Hearing Aid Profile (HAP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.hap.client.enabled=true
#DUAL Mode Transport support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.dualmode_transport_support=true
#Leaudio_offload
PRODUCT_PROPERTY_OVERRIDES += persist.bluetooth.leaudio_offload.disabled=false
#disable BT Config store
PRODUCT_PROPERTY_OVERRIDES +=  ro.vendor.bluetooth.btconfigstore=false
#FMD default Header Value
#length of Header(1B), Remaining Bytes are Data of Header
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.fmd_header=8:02:01:06:18:16:AA:FE:40
#AdvInterval(2B),KeyDataTimeout(4B),TxPwr(1B),AdvKeyDataSize(1B),RestartKeys(1B)
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.fmd_config_info=80:0C:60:90:0F:00:00:14:01
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=true
#Enable LeAudio Extension
PRODUCT_PROPERTY_OVERRIDES += bluetooth.core.le_audio.codec_extension_aidl.enabled=true
#Enable VSC Extension
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.vsc_enabled=true
#Enable A2DP Extension
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_codec_extensibility=true
#Xdump support over netlink socket
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.qcom.bluetooth.nl_xdump.supported=true
endif
ifeq ($(TARGET_BOARD_PLATFORM), parrot) # Netrani specific defines
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac-aptxadaptiver2
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#A2dp Multicast support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_mcast_test.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=true
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
#QC CSIP enable
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.csip_qti=true
#disable BT Config store
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.btconfigstore=false
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), trinket) # trinket specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=true
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), lito) # lito specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac-aptxadaptiver2
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=false
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
endif

ifeq ($(TARGET_BOARD_PLATFORM), bengal) # bengal specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=false
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=false
#Enable BT Config store for bengal
PRODUCT_PROPERTY_OVERRIDES +=  ro.vendor.bluetooth.btconfigstore=true
# Disable BTTPI (Bluetooth TPI) for Bengal
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.tpi_supported=0
endif

ifeq ($(TARGET_BOARD_PLATFORM), malabar) # Aldabra specific defines
# Disable BTTPI (Bluetooth TPI) for Aldabra
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.tpi_supported=0
# Default COP_Version for Aldabra (COM, APC)
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.service.bdroid.cop_ver_override="0x06,0x01,0x01,0x02,0x01,0x01,0x01,0x00,0x00,0x00,0x00,0x00,0x00"
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), holi) # holi specific defines
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=false
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), blair) # blair specific defines
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=false
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), atoll) # atoll specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac-aptxadaptive
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), sdm660)  # sdm660
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), msm8998) # MSM8998 specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=true
endif

ifeq ($(TARGET_BOARD_PLATFORM), msm8937) # msm8937 specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=pronto
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=false
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), msm8953) # MSM8953 specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=pronto
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=false
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), msm8909) # MSM8909 specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=pronto
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=false
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), msm8952) # MSM8952 specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=pronto
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=false
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), crow) # camano specific defines
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac-aptxadaptiver2
#aac frame control support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#A2dp Multicast support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_mcast_test.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#AptX Adaptive R2.1 support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aptxadaptiver2_1_support=true
#HearingAid support
PRODUCT_PROPERTY_OVERRIDES += persist.sys.fflag.override.settings_bluetooth_hearing_aid=true
#Basic Audio Profile (BAP) broadcast assist role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.assist.enabled=true
#Basic Audio Profile (BAP) broadcast source role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.broadcast.source.enabled=true
#Basic Audio Profile (BAP) unicast client role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bap.unicast.client.enabled=true
#Volume Control Profile (VCP) controller role is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.vcp.controller.enabled=true
#Coordinated Set Identification Profile (CSIP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.csip.set_coordinator.enabled=true
#Media Control Profile (MCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.mcp.server.enabled=true
#Call Control Profile (CCP) is enabled
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.ccp.server.enabled=true
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=true
endif

ifeq ($(BOARD_HAS_QTI_BT_XPAN), true) #XPAN is enabled
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qti.btadvaudio.target.support.xpan=true
endif

ifeq ($(TARGET_BOARD_PLATFORM), pitti) # Kalpeni specific defines
#Bluetooth SOC type
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.soc=cherokee
#split a2dp support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.enable.splita2dp=true
#a2dp offload capability
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_offload_cap=sbc-aptx-aptxtws-aptxhd-aac-ldac
#Embedded wipower mode
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.bluetooth.wipower=false
#TWS+ state support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.twsp_state.enabled=false
#Scrambling support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=true
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#ASHA central support
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.asha.central.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), seraph) # Balsam specific defines
# disable the default enabled src profiles
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.a2dp.source.enabled=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.hfp.ag.enabled=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.pbap.server.enabled=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.map.server.enabled=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.bas.client.enabled=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.device_id.vendor_id=0x001D
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.sap.server.enabled=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.pbap.sim.enabled=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.hfp.codec_aptx_voice.enabled=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.hfp.swb.aptx.power_management.enabled=false
PRODUCT_PROPERTY_OVERRIDES += persist.bluetooth.leaudio_offload.disabled=true
PRODUCT_PROPERTY_OVERRIDES += persist.bluetooth.leaudio.bypass_allow_list=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.leaudio.dual_bidirection_swb.supported=false
PRODUCT_PROPERTY_OVERRIDES += persist.bluetooth.leaudio.notify.idle.during.call=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.core.le.max_number_of_concurrent_connections=10

#enable sink profiles
PRODUCT_PROPERTY_OVERRIDES += bluetooth.device.class_of_device=32,4,4
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.a2dp.sink.enabled=true
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.bluetooth.split_a2dp_sink=true
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.a2dp_sink_offload.enabled=true
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.bluetooth.a2dp_sink_cap=sbc-aac
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_frm_ctl.enabled=true
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.scram.enabled=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.avrcp.controller.enabled=true
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.avrcp.target.enabled=true
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.hfp.hf.enabled=true
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.pbap.client.enabled=true
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.map.client.enabled=false
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.opp.enabled=true
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.gatt.enabled=true
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.pan.nap.enabled=true
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.pan.panu.enabled=true
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.hid.host.enabled=true
PRODUCT_PROPERTY_OVERRIDES += bluetooth.profile.hid.device.enabled=true
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.service.cpdata.loglvl=0
endif

ifeq ($(TARGET_BOARD_PLATFORM), hamoa) # Bluey/Hamoa specific defines
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#disable BT Config store
PRODUCT_PROPERTY_OVERRIDES +=  ro.vendor.bluetooth.btconfigstore=false
#Enable VSC Extension
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.vsc_enabled=true
#Disable SCO management by MM Audio
PRODUCT_PROPERTY_OVERRIDES += bluetooth.sco.managed_by_audio=false
#Disable HFP Software Data Path
PRODUCT_PROPERTY_OVERRIDES += bluetooth.hfp.software_datapath.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), hamoa_la) # hamoa_la specific defines
#AAC VBR support
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.aac_vbr_ctl.enabled=true
#disable BT Config store
PRODUCT_PROPERTY_OVERRIDES +=  ro.vendor.bluetooth.btconfigstore=false
#Enable VSC Extension
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qcom.bluetooth.vsc_enabled=true
#Disable SCO management by MM Audio
PRODUCT_PROPERTY_OVERRIDES += bluetooth.sco.managed_by_audio=false
#Disable HFP Software Data Path
PRODUCT_PROPERTY_OVERRIDES += bluetooth.hfp.software_datapath.enabled=false
endif

ifeq ($(TARGET_BOARD_PLATFORM), hamoa_la) # hamoa_la specific define flags
TARGET_USE_QTI_BT_CONFIGSTORE := true
TARGET_HAS_BT_QCV_FOR_SPF := true
BOARD_HAVE_QTI_BT_SERVICE_VER_1_1 := false
TARGET_USE_QTI_BT_SAR := true
TARGET_USE_QTI_BT_LMP_EVENT := true
BOARD_HAVE_QTI_BT_AIDL_SERVICE := true
TARGET_USE_HCI_MANIFEST_FRAGMENT = true
TARGET_HAS_QSH_BLE_FEATURE := true
BOARD_HAS_QTI_BT_XPAN := false
BOARD_HAS_QTI_BT_CP := true
BOARD_HAS_QCA_FM_SOC := "richwave"
BOARD_HAVE_QTI_FM_AIDL_SERVICE := true
TARGET_USE_QTI_BT_TPI := true
endif

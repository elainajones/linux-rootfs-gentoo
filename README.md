## Kernel configuration

- https://wiki.gentoo.org/wiki/OpenVPN#Kernel
```
Device Drivers  --->
    [*] Network device support  --->
        [*] Network core driver support
        <*>   Universal TUN/TAP device driver support
```
- https://wiki.gentoo.org/wiki/WireGuard#Kernel
```
Device Drivers  --->
    [*] Network device support  --->
        [*] Network core driver support
        <*>   WireGuard secure network tunnel
```
- https://wiki.gentoo.org/wiki/NetworkManager#Kernel
```
[*] Networking support  --->
      Networking options  --->
        <*> Packet socket
  [*] Wireless  --->
        <*>   cfg80211 - wireless configuration API
        [*]     cfg80211 wireless extensions compatibility
```
- https://wiki.gentoo.org/wiki/Intel#Kernel
```
Device Drivers  --->
    Misc devices  --->
        (only needed for DG2 onwards; see PXP related note)
        <M/*> Intel Management Engine Interface
          <M> ME Enabled Intel Chipsets
          <M> Intel Trusted Execution Envrionment with ME Interface
          <M> Intel MEI GSC embedded device
          <M>   Intel visual sensing controller device transport driver
          <M> Intel HDCP2.2 services of ME Interface
          <M> Intel PXP services of Me Interface
          <M> Intel GSC Proxy services of ME Interface
    Graphics support  --->
        <*> /dev/agpgart (AGP Support)  --->
            <*> Intel 440LX/BX/GX, I8xx and E7x05 chipset support
        <*> Direct Rendering Manager (XFree86 4.1.0 and higher DRI support)  --->
            Supported DRM Clients  --->
                [*] Enable legacy fbdev support for your modesetting driver
            <M/*> Intel 8xx/9xx/G3x/G4x/HD Graphics
              ()  Force probe driver for selected new Intel hardware
              [*] Enable capturing GPU state following a hang
              [*]   Compress GPU error state
              [*] Always enable userptr support
              [*] Enable Intel PXP Support
                  (only needed for DG2 onwards; enable MEI under misc devices)
              [ ] Enable KVM host support Intel GVT-g graphics virtualization
    [*] IOMMU Hardware Support  --->
        [*] Support for Intel IOMMU using DMA Remapping Devices
        [*]   Enable Intel DMA Remapping Devices by default
        [*]   Enable Intel IOMMU scalable mode by default
        [*]   Intel IOMMU performance events
```
- https://wiki.gentoo.org/wiki/Samba#Kernel
```
   [*] Network File Systems --->
       [*] SMB3 and CIFS support (advanced network filesystem)
           [*] Extended Statistics
           [*] Support legacy servers which use less secure dialects
           [*] CIFS Extended Attributes
               [*] CIFS POSIX Extentions
```
- https://wiki.gentoo.org/wiki/SSHFS#Kernel
```
File systems  --->
   [*] FUSE (Filesystem in Userspace) support
```
- https://wiki.gentoo.org/wiki/MTP#Kernel
```
File systems  --->
   [*] FUSE (Filesystem in Userspace) support
```
- https://wiki.gentoo.org/wiki/Libvirt#Kernel
```
[*] Networking support
    Networking Options  --->
        [*] Network packet filtering framework (Netfilter)  --->
            [*] Advanced netfilter configuration
            Core Netfilter Configuration  --->
                <*> "conntrack" connection tracking match support
                <*> CHECKSUM target support
            IPv6: Netfilter Configuration  --->
                <*> IP6 tables support (required for filtering)
                  <*> ip6tables NAT support

            <*> Ethernet Bridge tables (ebtables) support  --->
                <*> ebt: nat table support
                <*> ebt: mark filter support
        [*] QoS and/or fair queueing  --->
            <*> Hierarchical Token Bucket (HTB)
            <*> Stochastic Fairness Queueing (SFQ)
            <*> Ingress/classifier-action Qdisc
            <*> Netfilter mark (FW)
            <*> Universal 32bit comparisons w/ hashing (U32)
            [*] Actions
            <*>    Traffic Policing
            <*>    Checksum Updating
```
- https://wiki.gentoo.org/wiki/Power_management/Guide/en#Minimum_kernel_setup
```
Power management and ACPI options --->
  [*] Device power management core functionality
  [*] ACPI (Advanced Configuration and Power Interface) Support --->
    <*> AC Adapter
    <*> Battery
    <*> Button
    <*> Video
    <*> Fan
    <*> Processor
    <*> Thermal Zone
  CPU Frequency scaling --->
    [*] CPU Frequency scaling
    Default CPUFreq governor (schedutil) --->
    <*> 'performance' governor
    <*> 'powersave' governor
    <*> 'userspace' governor for userspace frequency scaling
    <*> 'ondemand' cpufreq policy governor
    <*> 'conservative' cpufreq governor
    [*] 'schedutil' cpufreq policy governor
    *** CPU frequency scaling drivers ***
    <*> ACPI Processor P-States driver
    *** shared options ***
    [*] Current frequency derived from HW provided feedback
```
```
Device Drivers --->
  <*> Thermal drivers --->
    (0) Emergency poweroff delay in milli-seconds
    [*] Expose thermal sensors as hwmon device
    Default Thermal governor (step_wise) --->
    [*] Fair-share thermal governor
    [*] Step_wise thermal governor
    [*] Bang Bang thermal governor
    [*] User_space thermal governor
    [*] Power allocator thermal governor
    Intel Thermal drivers --->
      <M> Intel PowerClamp idle injection driver
      <M> X86 package temperature thermal driver
      < > Intel SoCs DTS thermal driver
      ACPI INT340X thermal drivers --->
        <M> ACPI INT340X thermal drivers
      <M> Intel PCH Thermal Reporting Driver
```
```
Device Drivers --->
  <*> Generic powercap sysfs driver --->
    <M> Intel RAPL Support via MSR Interface
```
- https://wiki.gentoo.org/wiki/AMDGPU#Hardware_detection
```
Processor type and features  --->
    [*] MTRR (Memory Type Range Register) support 
Memory Management options  --->
    [*] Memory hotplug   --->
    [*]   Allow for memory hot remove 
    [*] Device memory (pmem, HMM, etc...) hotplug support 
    [*] Unaddressable device memory (GPU memory, ...) 
Device Drivers  --->
    [*] PCI support   --->
        [*] PCIE Express Port Bus support   --->
            [*] PCIE Express Hotplug driver 
    Graphics support  --->
        <*/M> Direct Rendering Manager (XFree86 4.1.0 and higher DRI support)  --->
            Supported DRM clients  --->
                [*] Enable legacy fbdev support for your modesetting driver 
            < > ATI Radeon 
            <M/*> AMD GPU 
            [ /*]   Enable amdgpu support for SI parts 
                    (only needed for Southern Islands GPUs with the amdgpu driver)
            [ /*]   Enable amdgpu support for CIK parts 
                    (only needed for Sea Islands GPUs with the amdgpu driver)
                    ACP (Audio CoProcessor) Configuration  ---> 
                        [*] Enable AMD Audio CoProcessor IP support 
                            (only needed for APUs)
                    Display Engine Configuration  --->
                        [*] AMD DC - Enable new display engine 
                        [ /*] AMD DC support for Southern Islands ASICs 
            [*] HSA kernel driver for AMD GPU devices 
            [*]   Enable HMM-based shared virtual memory manager 
    <*/M> Sound card support   --->
        <*/M> Advanced Linux Sound Architecture   --->
            [*] PCI sound devices  --->
                HD-Audio  --->
                    <*> HD Audio PCI 
                    [ /*] Support initialization patch loading for HD-audio 
                    [ /*] Use the device identifier field for controls 
                    (2048)   Pre-allocated buffer size for HD-audio driver 
                    <*> Build whatever audio codec your soundcard needs codec support
                    <*/M> HD-audio HDMI codec support 
```
- https://wiki.gentoo.org/wiki/ALSA#Kernel
```
 General setup --->
   -*- System V IPC
 Device Drivers --->
   <*> Sound card support  --->
     <*> Advanced Linux Sound Architecture  --->
       [*] PCI sound devices  --->
         <Select the audio controller driver(s) for the system's audio controller(s)>
       HD-Audio --->
         <Select a codec or enable all and let the generic parse choose the right one>
         [*] ...
       [*] USB sound devices  --->
         <Must have as some cards are presented as USB devices>
         [*] USB Audio/MIDI driver
```
```
 Device Drivers --->
   <*> Sound card support  --->
     <*> Advanced Linux Sound Architecture  --->
       -*- Dynamic device file minor numbers
       (32) Max number of sound cards
```
- https://wiki.gentoo.org/wiki/Dm-crypt#Kernel_Configuration
```
[*] Enable loadable module support  --->
Device Drivers --->
  [*] Multiple devices driver support (RAID and LVM)  --->
    <*> Device mapper support
    <*> Crypt target support
```
```
[*] Cryptographic API  --->
  Block ciphers --->
    <*> AES (Advanced Encryption Standard)
  Length-preserving ciphers and modes --->
    <*> XTS (XOR Encrypt XOR with ciphertext stealing)
  Hashes, digests, and MACS --->
    <*> SHA-224 and SHA-256
```
```
General setup  --->
  [*] Initial RAM filesystem and RAM disk (initramfs/initrd) support
```
```
Device Drivers --->
  [*] Block Devices  --->
    <*> Loopback device support
File systems --->
  <*> FUSE (Filesystem in Userspace) support
[*] Cryptographic API  --->
  Hashes, digests, and MACs --->
    <*> RIPEMD-160
    <*> SHA-384 and SHA-512
    <*> Whirlpool
  Length-preserving ciphers and modes --->
    <*> LRW (Liskov Rivest Wagner)
  Block ciphers --->
    <*> Serpent
    <*> Twofish
```

## Grub

```
GRUB_CMDLINE_LINUX="crypt_root=UUID=<luks partition> real_root=UUID=<decrypted luks partition> rootfstype=ext4"
```

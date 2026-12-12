#! /usr/bin/env bash

post_install() {
    default=(
        "NetworkManager"
        "libvirtd"
        "fwupd"
        "thermald"
        "fcron"
        "chronyd"
    )
    boot=(
        "alsasound"
    )
    for i in ${default[@]}; do
        if (which $i 2>/dev/null); then
            rc-service $i start
            rc-update add $i default
        fi
    done
    for i in ${boot[@]}; do
        if (which $i 2>/dev/null); then
            rc-service $i start
            rc-update add $i boot
        fi
    done

    if (which fcron 2>/dev/null); then
        emerge --config sys-process/fcron
    fi
}

declare developer=(
    # Developer tools
    "app-vim/gnupg"
    "app-editors/vim"
    "dev-vcs/git"
    "app-text/dos2unix"
    "dev-util/ctags" # ctags needed for jump to definition in vim
    "app-shells/pwsh-bin" # for linting in vim: Install-Module -Name PSScriptAnalyzer -Force
    "dev-python/bashate" # Bash linting in vim
    "app-eselect/eselect-python"
)

declare base=(
    # Filesystems
    "net-fs/cifs-utils"
    "net-fs/sshfs"
    "sys-fs/jmtpfs"
    "sys-fs/ntfs3g"
    "sys-fs/dosfstools"
    "sys-fs/exfatprogs"
    "sys-fs/cryptsetup"
    "sys-apps/mlocate"
    "sys-block/io-scheduler-udev-rules"
    # Archive tools
    "app-arch/unzip"
    "app-arch/zip"
    # dev-lang/go
    # Networking
    "net-analyzer/arp-scan"
    "net-analyzer/nmap"
    "net-misc/networkmanager"
    # VPN
    "net-vpn/openvpn"
    "net-vpn/wireguard-tools"
    # System/Admin tools
    "sys-apps/pciutils"
    "sys-apps/usbutils"
    "sys-apps/smartmontools"
    "app-misc/tmux"
    "app-misc/screen"
    "sys-process/htop"
    "app-portage/gentoolkit" # 'equery uses <package>' to see available use flags
    "sys-fs/cryptsetup"
    "sys-process/fcron"
    "app-admin/sysklogd"
    "app-eselect/eselect-repository"
    "sys-apps/fwupd"
    "sys-power/thermald"
    "net-misc/chrony"
    # Bash tools
    "app-admin/sudo"
    "app-shells/bash-completion"
    # Multimedia
    "app-text/ghostscript-gpl"
    "media-libs/exiftool"
    # Web
    "www-client/links"
    # Secure boot
    "app-crypt/sbsigntools"
    "sys-boot/shim"
    "sys-boot/mokutil"
    "sys-boot/efibootmgr"
)

declare desktop=(
    # Fonts
    "media-fonts/libertine"
    "media-fonts/joypixels"
    "media-fonts/noto-cjk"
    "media-fonts/noto-emoji"
    "media-fonts/fontawesome"
    "media-fonts/liberation-fonts"
    "media-fonts/dejavu"
    "media-fonts/terminus-font"
    # Spelling
    "app-dicts/aspell-en"
    "app-dicts/myspell-en"
    # Web
    "www-client/firefox"
    "net-im/discord"
    # Multimedia
    "app-text/atril"
    "app-office/libreoffice"
    "media-gfx/xsane"
    "app-text/xournalpp"
    "media-gfx/ristretto"
    "media-video/mpv"
    "media-video/vlc"
    "media-gfx/inkscape"
    "media-gfx/gimp"
    "app-text/pdfarranger"
    # XFCE
    "x11-misc/redshift"
    "x11-themes/numix-gtk-theme"
    "xfce-base/xfce4-meta"
    "xfce-extra/xfce4-battery-plugin"
    "xfce-extra/xfce4-clipman-plugin"
    "xfce-extra/xfce4-cpufreq-plugin"
    "xfce-extra/xfce4-cpugraph-plugin"
    "xfce-extra/xfce4-notifyd"
    "xfce-extra/xfce4-screenshooter"
    "xfce-extra/xfce4-systemload-plugin"
    "xfce-extra/xfce4-taskmanager"
    "gnome-extra/nm-applet"
    # Vitalization
    "app-emulation/qemu"
    "app-emulation/virt-manager"
)

nvidia=(
    "x11-drivers/nvidia-drivers"
)
amd=(
)

args=()
case $1 in
    base)
        args=(${base[@]})
        ;;
    desktop)
        args=(${desktop[@]})
        ;;
    dev)
        args=(${developer[@]})
        ;;
    *)
        exit
esac

emerge --ask ${args[@]}
[ $? -eq 0 ] && post_install

# emerge --oneshot --ask \
#     app-portage/cpuid2cpuflags

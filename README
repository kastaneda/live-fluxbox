# Флешка

Якась система на базі Debian-live, що після запуску живе у RAM.

Щоб на системі з UEFI можна було завантажитись, достатньо звичайної флешки з трьома файлами:

 - `EFI/BOOT/bootx64.efi`
 - `EFI/BOOT/grub.cfg`
 - `EFI/BOOT/live-image-amd64.hybrid.iso`

## `EFI/BOOT/bootx64.efi`

```
grub-mkimage -o bootx64.efi -p /efi/boot -O x86_64-efi \
    fat iso9660 part_gpt part_msdos \
    normal linux configfile loopback \
    ls search search_fs_uuid search_fs_file test
```

## `EFI/BOOT/grub.cfg`

```
menuentry "Fluxbox" {
    set isofile="/EFI/BOOT/live-image-amd64.hybrid.iso"
    loopback loop $isofile
    linux (loop)/live/vmlinuz boot=live components live-config.locales=uk_UA.UTF-8 live-config.timezone=Europe/Kyiv findiso=$isofile toram hidpi
    initrd (loop)/live/initrd.img
}
```

## `EFI/BOOT/live-image-amd64.hybrid.iso`

```
sudo apt install live-build
sudo lb clean --all; lb config; time sudo lb build; notify-send "Done"
```

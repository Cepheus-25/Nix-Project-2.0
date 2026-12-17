# Nix-Project-2.0
This is the one you could use instantly

These are steps on how to make it easier Do changes to disko.nix after lsblk stuff

Then do, sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount --flake .#Andromeda

To verify the formatting, mount | grep /mnt

To generate a nixos hardware file nixos-generate-config --no-filesystems --root /mnt

Copy the files

Install sudo nixos-install --flake .#Andromeda reboot

After boot you can turn on tpm 2.0 way unlocking the system as it can get annoying really soon.
#This is a command on the nixos wiki. I would read it first
systemd-cryptenroll --wipe-slot=tpm2 --tpm2-device=auto /dev/disk/by-uuid/YOUR-UUID
For verification 
sudo systemd-cryptenroll /dev/diskname

# Step 1: Temporary GRUB edit (to boot into Debian)

## When the Debian GRUB menu pops up:
1. Highlight Debian GNU/Linux (or Graphical install / Install on the USB) and press e.
2. Use the arrow keys to find the line starting with ```linux``` (it usually ends with ```quiet``` or ```---```).
### 3. Move to the very end of that line, add a space, and type ```iommu=pt```
4. Press Ctrl + X (or F10) to boot with it.


# Step 2: One-line copy-paste command (inside Debian terminal)

## Once you log into Debian Trixie, open a terminal and paste this single command to permanently add iommu=pt, fix the UEFI fallback boot path at the same time, and update GRUB:
```sudo sed -i 's/^GRUB_CMDLINE_LINUX_DEFAULT="\([^"]*\)"/GRUB_CMDLINE_LINUX_DEFAULT="\1 iommu=pt"/' /etc/default/grub && sudo grub-install --removable && sudo update-grub```

-Gemini

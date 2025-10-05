Player Movement Prototype in Assembly
==========================================

This is a simple prototype written in assembly that simulates the movement of a character. The program uses BIOS interrupts to control keyboard input and display the player's movement in VGA graphic mode.


# Booting from USB (BIOS or UEFI with CSM)

This project can boot from a USB flash drive if it is burned correctly and used on a computer with:

- classic BIOS, or
- UEFI system with Legacy mode (CSM - Compatibility Support Module) enabled.

How to burn the image to a USB:
sudo dd if=os.img of=/dev/sdX bs=512 status=progress


# If you modify a script, you can assemble and update it in the image like this

in Linux or macOS:

nasm -f bin src/mbr.asm -o bin/mbr
nasm -f bin src/main.asm -o bin/main

dd if=bin/mbr of=image count=1 bs=512 
dd if=bin/main of=image count=8 bs=512 seek=1

 
# Used interrupts

- INT 0x13 AH=0x42: extended read with LBA.
- INT 0x10 AH=0x0E: print character on screen.
- INT 0x16 AH=0x00: read key from keyboard.


# Notes

- No file system

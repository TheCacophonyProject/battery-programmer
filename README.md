# Battery Programmer

This is the software that is used for programming the batteries

## Setup

### Materials

- Raspberry Pi Zero 2 W (Raspberry Pi 3 would probably be fine also)
- SD card
- Hat
- Cable

### Raspberry Pi OS

- Download [Raspberry Pi Imager](https://www.raspberrypi.com/software/)
- Flash Raspberry Pi OS Lite (64-bit) to an SD card using Raspberry Pi Imager. In the imager settings, configure your hostname, SSH, and Wi-Fi before flashing.

### Enable UART

- `sudo raspi-config`
- -> `Interface Options`
- -> `Serial Port`
- Would you like a login shell to be accessible over serial? `No`
- Would you like the serial port hardware to be enabled? `Yes`
- Exit and don't reboot.
- `sudo vi /boot/firmware/config.txt` at the end add:

```bash
# Disable Bluetooth to free up a UART
dtoverlay=disable-bt
dtoverlay=pi3-disable-bt
```

- Reboot the RPi3

### Packages

- `sudo apt update`
- `sudo apt install -y python3-pip python3-rpi.gpio pipx`
- `pipx install pymcuprog==3.14.2.9`
- `sudo ln -s ~/.local/bin/pymcuprog /usr/bin/`
- Finally get the latest `.deb` release using `wget` and install using `sudo dpkg -i <package>.deb`

## Programming batteries

After the software is all installed the red LED should be flashing.

To update the firmware:

- Power the battery
- Press in the programming cable
- Press the button on the HAT
- The LED should go from flashing RED to flashing BLUE, once it is done it will flash GREEN for a couple of seconds. If all 3 LEDs flash that means that something went wrong and it was not programme properly.

## Changing the firmware

To get the latest released firmware you can just download the latest .deb package and install it again.

If wanting to upload a different firmware you can manually place the firmware at `/etc/battery-programmer/battery-firmware`

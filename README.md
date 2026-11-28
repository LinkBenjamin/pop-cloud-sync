# pop-cloud-sync
Script to help Pop move his USB stick's contents to his iCloud

# How To Use

The script will copy a specific folder from a USB stick.

`./copier.sh <USB_VOLUME> <FOLDER>`

The USB_VOLUME parameter can be found by running `ls /Volumes` and identifying the drive you want to copy from.

The FOLDER parameter is the folder name that you want to copy.  If you want the whole drive to copy, leave it blank.

> NOTE: We're making the assumption you have enough space in your iCloud to hold the files you're copying.
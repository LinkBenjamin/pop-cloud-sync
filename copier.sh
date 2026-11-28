#!/bin/zsh

if [[ -z "$1" ]]; then
  echo "Usage: $0 <USB_DRIVE_NAME> <FOLDER_NAME> --> You can find the drive name with > ls /Volumes.  <FOLDER_NAME> can be omitted if you want the whole drive." >&2
  exit 1
fi

DRIVE_NAME=$1

if [[ -z "2" ]]; then
  SRC="/Volumes/$DRIVE_NAME"
else
  SRC="Volumes/$DRIVE_NAME/$FOLDER_NAME"
fi

DEST="$HOME/Library/Mobile Documents/com~apple~CloudDocs/$DRIVE_NAME"

if [[ -d "$SRC" ]]; then
  cp -R "$SRC" "$DEST"
  echo "Copied $SRC into $DEST successfully." >&2
else
  echo "Source folder not found: $SRC" >&2
  exit 1
fi
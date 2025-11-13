#!/bin/bash

# A self-cleaning script to send a command to the ESP8266 servo controller.
# It automatically finds and kills any process locking the serial port
# before sending its command.
#
# Usage: ./baud.sh <angle>
# Example: ./baud.sh 90

# --- Configuration ---
DEVICE="/dev/ttyUSB0"
BAUD_RATE="115200"
# --- End Configuration ---

# 1. Check for command-line argument
if [ -z "$1" ]; then
  echo "Error: No angle provided."
  echo "Usage: $0 <angle>"
  exit 1
fi

# 2. Find and Kill the locking process
echo "--> Checking for any process locking $DEVICE..."

# Use fuser to find the PID. The output is redirected to a variable.
# 2>/dev/null suppresses error messages if no process is found.
PID=$(sudo fuser $DEVICE 2>/dev/null | awk '{print $NF}')

if [ ! -z "$PID" ]; then
  # If a PID was found, kill it.
  echo "--> Found process with PID $PID. Terminating it now."
  sudo kill -9 $PID
  # Wait briefly for the OS to release the port lock
  sleep 0.1
else
  echo "--> Port is clear. No process to kill."
fi

# 3. Configure the serial port and send the command
echo "--> Configuring port and sending command..."
# Use stty to set the correct baud rate and parameters.
sudo stty -F $DEVICE $BAUD_RATE raw -echo

# Send the angle argument to the device.
# This needs sudo if the user doesn't have direct write permissions.
echo "$1" | sudo tee $DEVICE > /dev/null

echo "--> Command '$1' sent successfully to $DEVICE."

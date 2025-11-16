#!/bin/bash

set -e

echo;echo "$0: free disk space"
df . -h

echo;echo "$0: audio devices"
cat /proc/asound/cards
HWID=$(cat /proc/asound/cards | grep '\[STK1160 ' | cut -d " " -f2)
if [[ -z $HWID ]]; then
	echo no STK1160 audio device found
	exit 1
fi
echo "$0: detected STK1160 audio device at hardware ID $HWID"

############ recording time HH:MM:SS
# C90 auto reverse
#DURATION=01:30:00
# testing
DURATION=00:00:10

#####################
OUTFOLDER=~/Music/
OUTFILE=$OUTFOLDER/rec_$(date +%y%m%d_%H%M%S).mp3
mkdir -p $OUTFOLDER

#if [[ "$1" == "debug" ]]; then
#    echo "$0: debugging mode"
#    SHUTDOWN=0
#else
#    echo "$0: productive mode"
#    SHUTDOWN=1
#    if [[ $EUID -ne 0 ]]; then
#       echo "This script must be run as root" 1>&2
#       exit 1
#    fi    
#fi

echo;echo "$0: grabbing into $OUTFILE"
ffmpeg -f alsa -i hw:$HWID -acodec libmp3lame -ar 44100 -ab 192k -t $DURATION  $OUTFILE


#if [[ "$SHUTDOWN" == "1" ]]; then
#    echo shut down in 10 min... press Ctrl-C to stop
#    sleep 600
#    shutdown -h now
#fi

exit 0

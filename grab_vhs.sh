#!/bin/bash

set -e

v4l2-ctl --set-standard=pal

echo;echo "$0: free disk space"
df . -h

echo;echo "$0: video devices"
ls /dev/video*

echo;echo "$0: audio devices"
cat /proc/asound/cards
HWID=$(cat /proc/asound/cards | grep '\[STK1160 ' | cut -d " " -f2)
if [[ -z $HWID ]]; then
	echo no STK1160 audio device found
	exit 1
fi
echo "$0: detected STK1160 audio device at hardware ID $HWID"

############ recording time HH:MM:SS
# VHS E240
#DURATION=04:00:00
# VHS E180
#DURATION=03:00:00
# VHS E30
#DURATION=00:30:00
# testing
DURATION=00:00:10

#####################
OUTFOLDER=~/Videos/
OUTFILE=$OUTFOLDER/rec_$(date +%y%m%d_%H%M%S).mp4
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

#hqdn3d
#luma Spatial luma strength (0.0-100.0)
#chroma Spatial chroma strength (0.0-100.0)
#luma_strength Temporal luma strength (0.0-100.0)
#chroma_strength Temporal chroma strength (0.0-100.0)
echo;echo "$0: grabbing into $OUTFILE"
ffmpeg -i /dev/video0 -f alsa -i hw:$HWID -vcodec h264 -vf "yadif, hqdn3d=chroma_spatial=100" -acodec libmp3lame -ac 1 -t $DURATION  $OUTFILE



#if [[ "$SHUTDOWN" == "1" ]]; then
#    echo shut down in 10 min... press Ctrl-C to stop
#    sleep 600
#    shutdown -h now
#fi

exit 0

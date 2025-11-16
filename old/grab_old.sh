#!/bin/bash

set -e

#http://linux.goeszen.com/digitising-vhs-tapes-on-linux.html
# mencoder -ss 0:05:30 -endpos 526.4 -ovc copy -oac copy -o out.avi in.avi
#-mc <seconds/frame>
#-pix_fmt yuv420p

# reconnect stk116 usb device until two sound card appear
# cat /proc/asound/cards 
# "stk1160mixer"
# "Controlle"


# find the device with "Controlle" 
#cat /proc/asound/cards
HWID=2
#HWID=`cat /proc/asound/cards | grep '\[Controlle ' | cut -d " " -f2`
echo "$0: detected STK1160 audio device at hardware ID $HWID"

ENDPOS=02:00:00
DATE=`date +%y%m%d_%H%M%S`
FILE=rec_$DATE.avi

if [[ "$1" == "debug" ]]; then
    echo "$0: debugging mode"
    SHUTDOWN=0
else
    echo "$0: productive mode"
    SHUTDOWN=1
    if [[ $EUID -ne 0 ]]; then
       echo "This script must be run as root" 1>&2
       exit 1
    fi    
fi


echo "$0: grabbing into $FILE"
mencoder tv:// -tv channel=0:driver=v4l2:device=/dev/video0:normid=5:\
input=0:width=720:height=576:norm=PAL:fps=25:\
alsa:adevice=hw.$HWID:forceaudio:\
brightness=0:contrast=0:hue=0:saturation=0 \
-noskip \
-aspect 4:3 \
-ovc lavc -lavcopts vcodec=ffvhuff \
-oac mp3lame -lameopts cbr:br=128 \
-mc 30 \
-endpos $ENDPOS \
-o $FILE

#mencoder tv:// -tv channel=0:driver=v4l2:device=/dev/video0:normid=5:\
#input=0:width=720:height=576:norm=PAL:fps=25:\
#alsa:adevice=hw.$HWID:forceaudio:\
#brightness=0:contrast=0:hue=0:saturation=0:\
#buffersize=16 \
#-noskip \
#-aspect 4:3 \
#-ovc lavc -lavcopts vcodec=ffvhuff \
#-oac pcm \
#-ovc copy \
#-endpos $ENDPOS \
#-o $FILE

#mencoder -tv driver=v4l2:outfmt=mjpeg:alsa:adevice=copy:immediatemode=0:norm=PAL tv://

#mencoder tv:// -tv alsa:adevice=hw.$HWID:immediatemode=0:forceaudio \
#-oac mp3lame -lameopts cbr:br=128 \
#-o 1.mp3
#


#avconv -f video4linux2 -i /dev/video0 -f alsa -i hw:$HWID \
# -acodec mp3 \
# -vcodec mjpeg -r 25 -q:v 3 -aspect 4:3 -s 720x576 -vsync cfr \
# -t $ENDPOS \
# -y $FILE 2>&1 | tee $FILE.log
# # avconf dies on unexpected input frame bytes


if [[ "$SHUTDOWN" == "1" ]]; then
    echo shut down in 10 min... press Ctrl-C to stop
    sleep 600
    shutdown -h now
fi

exit 0

-immediatemode=1 \
ffmpeg -i  Ungarn1998.avi -vf "setpts=1.5*PTS" -vcodec copy -acodec copy Ungarn1998.mkv

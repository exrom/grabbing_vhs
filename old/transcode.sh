#!/bin/bash

MENC=e:/Programme/mplayer/mencoder
OUTFOLDER=transcode

#hqdn3d
#luma Spatial luma strength (0.0-100.0)
#chroma Spatial chroma strength (0.0-100.0)
#luma_strength Temporal luma strength (0.0-100.0)
#chroma_strength Temporal chroma strength (0.0-100.0)

function transcode {
    IN=$1
    START=$2
    STOP=$3
    DELAY=$4
    OUT=$5
    echo "transcode: infile:         $IN"
    echo "transcode: startpos:       $START"
    echo "transcode: duration:       $STOP"
    echo "transcode: audio delay:    $DELAY"
    echo "transcode: outfile:        $OUT"

#$MENC -ss 0:00:01 -endpos 00:23:45 -delay -0.900 -ovc copy -oac copy -o Unsere_Heimat_1989.mkv $IN
#ffmpeg -i $IN -ss 0:00:01 -to 00:23:45 -c copy Unsere_Heimat_1989.mkv
mkdir -p $OUTFOLDER
ffmpeg -y \
    -i $IN -itsoffset $DELAY -i $IN  -map 0:v -map 1:a \
    -ss $START -t $STOP \
    -vf "crop=688:544, yadif, hqdn3d=chroma_spatial=100, setpts=1.0003386563*PTS" \
    -vcodec h264 \
    -acodec mp3 -ar 44100 -ac 1 -ab 64k \
    $OUTFOLDER/$OUT
}


# Ton zu spät -> mit minus korrigieren

transcode Bau98.avi             00:00:03 00:08:53 -6   Bau_1998.mkv

touch shutdown
shutdown -s -t 1000

exit 0


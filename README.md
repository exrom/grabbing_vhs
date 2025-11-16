# Scripts for digitizing VHS video tapes with STK1160 USB device

Env: lubuntu

Hardware:
lsusb
ID 05e1:0408 Syntek Semiconductor Co., Ltd STK1160 Video Capture Device

## prereq

sudo apt-get -y install qv4l2 v4l-utils
v4l2-ctl --set-standard=pal

# play

qv4l2
	# ? ALSA lib pcm.c:8740:(snd_pcm_recover) overrun occurred
	# ! capture > set audio buffer cap: 2000ms

vlc > media >  open capture device > /dev/video0 +  hw:3,0
	grab: convert > avi, video:keep, audio:keep --> bit rate 172M :-(
	vlc 3.0: no MKV, no MJPEG


## links

https://wiki.ubuntuusers.de/Videograbbing/
https://community.topazlabs.com/t/hqdn3d-filter-for-digitized-analog-sources-such-as-vhs/50994

# ai

https://www.perplexity.ai
what audio and video codecs and which container format are best suited for most tvs

For most TVs in 2025, the best-suited audio and video codecs are as follows:
Summary for Most TVs in 2025
    Video Codec: H.264 for universal compatibility, H.265 for 4K/HDR content, AV1 for future-proofing and better compression.
    Audio Codec: AAC is best for compatibility and quality.
    Container Format: MP4 is the most widely supported format.
This combination balances quality, device compatibility, and streaming efficiency for most TVs available today and in 2025.

#!/bin/bash

# Wait for Janus to be ready (simplistic check)
sleep 5

echo "Starting GStreamer pipeline..."

gst-launch-1.0 -v \
    v4l2src device=/dev/video0 ! \
    videoconvert ! \
    video/x-raw,format=I420,width=640,height=480,framerate=30/1 ! \
    x264enc tune=zerolatency bitrate=500 speed-preset=ultrafast ! \
    rtph264pay config-interval=1 pt=96 ! \
    udpsink host=127.0.0.1 port=5002

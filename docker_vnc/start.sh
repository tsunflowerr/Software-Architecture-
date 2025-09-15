#!/bin/bash

/usr/sbin/sshd
su - user -c "vncserver :1 -geometry 1280x800 -depth 24"
tail -f /dev/null

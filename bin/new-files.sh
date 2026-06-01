#!/bin/bash

# /group.com.apple
# /com.apple
# /Firefox
# /Dropbox
# /Code

since=$1

if [ -z "$since" ]; then
    echo Missing time arg
    exit -1
fi

filename=files-`date "+%d-%H_%M"`.new.log
date > $filename
echo "New files since $since ago" >> $filename

sudo find -s ~ -ctime $since \! \( -path '*/Firefox*' \
    -or -path '*/Code*' \
    -or -path '*/com.apple*' \
    -or -path '*/Dropbox*' \
    -or -path '*/.dropbox*' \
    -or -path '*/ch.protonvpn*' \
    -or -path '*/group.com.apple*' \
    \) >> $filename


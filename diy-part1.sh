#!/bin/bash
#
# OpenWrt DIY script part 1 (run before updating feeds)
#

set -e

# Add the helloworld feed.
grep -qxF 'src-git helloworld https://github.com/fw876/helloworld' feeds.conf.default ||
  echo 'src-git helloworld https://github.com/fw876/helloworld' >> feeds.conf.default

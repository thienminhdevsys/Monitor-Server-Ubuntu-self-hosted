#!/bin/bash
echo "Run setup.sh file"
echo "Installing Netdata ..."

curl https://get.netdata.cloud/kickstart.sh > /tmp/netdata-kickstart.sh && DEBIAN_FRONTEND=noninteractive sh /tmp/netdata-kickstart.sh --stable-channel --non-interactive
if [ $? -eq 0 ]; then
	echo "Install success"
else
	echo "Install FAILED"
	exit 1
fi

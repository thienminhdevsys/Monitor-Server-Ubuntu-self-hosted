#!/bin/bash


echo "Backing up custom health configs..."
sudo cp -r /etc/netdata/health.d /home/minhthien/Project/Simple-monitoring/backup-config-alert-$(date +%Y%m%d) 2>/dev/null
echo "=== Starting Netdata cleanup ==="

# Bước 1: Dừng service trước khi làm gì khác (bài học từ lỗi process vẫn chạy dù xóa file)
echo "Stopping netdata service..."
sudo systemctl stop netdata 2>/dev/null

# Bước 2: Chạy uninstaller chính thức (nếu còn file kickstart)
if [ -f /tmp/netdata-kickstart.sh ]; then
    echo "Found kickstart script, running uninstall..."
    sudo sh /tmp/netdata-kickstart.sh --uninstall --non-interactive
else
    echo "Kickstart script not found, downloading fresh copy..."
    curl https://get.netdata.cloud/kickstart.sh > /tmp/netdata-kickstart.sh && sh /tmp/netdata-kickstart.sh
fi

# Bước 3: Dọn sạch file init.d cũ còn sót (bài học từ lần dashboard vẫn "loaded" từ /etc/init.d)
echo "Removing legacy init script..."
sudo rm -f /etc/init.d/netdata

# Bước 4: Purge toàn bộ package liên quan, kể cả sót lại
echo "Purging any remaining netdata packages..."
sudo apt-get purge -y 'netdata*' 2>/dev/null
sudo apt-get autoremove -y

# Bước 5: Xóa toàn bộ thư mục còn sót
echo "Removing leftover directories..."
sudo rm -rf /etc/netdata /var/lib/netdata /var/cache/netdata /var/log/netdata /usr/lib/netdata /usr/libexec/netdata /opt/netdata

# Bước 6: Reload systemd để "quên" hẳn service cũ
echo "Reloading systemd..."
sudo systemctl daemon-reload
sudo systemctl reset-failed

# Bước 7: Dọn file tạm
echo "Removing temporary files..."
rm -f /tmp/netdata-kickstart.sh

echo "=== Cleanup complete ==="

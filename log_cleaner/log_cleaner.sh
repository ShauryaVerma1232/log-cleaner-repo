LOG_DIR="/var/log"
ARCHIVE_DIR="/var/log/archive"
sudo mkdir -p $ARCHIVE_DIR
find $LOG_DIR -type f -name "*.log" -mtime +15 -exec gzip {} \; -exec mv {}.gz $ARCHIVE_DIR \;
echo "Log files older than 15 days have been compressed and moved to $ARCHIVE_DIR"
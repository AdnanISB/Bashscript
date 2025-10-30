#!/bin/bash

SOURCE_DIR="/workspaces/Bashscript"
BACKUP_DIR="/backup"
S3_BUCKET="s3://my-backup-s3bucket-daily"

sudo mkdir -p $BACKUP_DIR
sudo cp -r $SOURCE_DIR $BACKUP_DIR
aws s3 sync $BACKUP_DIR $S3_BUCKET

echo "✅ Backup completed successfully."

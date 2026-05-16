#!/bin/bash
# Backup files to AWS S3

BUCKET="prasad-devops-portfolio-2024"
BACKUP_DIR="/mnt/c/projects"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
BACKUP_NAME="backup-$TIMESTAMP.tar.gz"

echo "============================================"
echo "   S3 BACKUP SCRIPT - $(date)"
echo "============================================"

echo ""
echo "📦 Creating backup archive..."
tar -czf /tmp/$BACKUP_NAME -C $BACKUP_DIR . 2>/dev/null
echo "  Archive: /tmp/$BACKUP_NAME"
echo "  Size: $(du -sh /tmp/$BACKUP_NAME | cut -f1)"

echo ""
echo "☁️  Uploading to S3..."
aws s3 cp /tmp/$BACKUP_NAME s3://$BUCKET/backups/$BACKUP_NAME

if [ $? -eq 0 ]; then
    echo "  ✅ Upload successful!"
    echo "  Location: s3://$BUCKET/backups/$BACKUP_NAME"
else
    echo "  ❌ Upload failed!"
fi

echo ""
echo "🗑️  Cleaning up local archive..."
rm /tmp/$BACKUP_NAME
echo "  ✅ Done!"

echo ""
echo "📋 All backups in S3:"
aws s3 ls s3://$BUCKET/backups/ 2>/dev/null || echo "  No backups found"

echo ""
echo "============================================"
echo "   BACKUP COMPLETE!"
echo "============================================"

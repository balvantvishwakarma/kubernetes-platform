#!/bin/bash
#===============================================================================
# Enterprise Kubernetes Platform - etcd Backup Script
# Author: Balvant Vishwakarma
# Description: Automated etcd snapshot backup with S3 upload
#===============================================================================

set -euo pipefail

readonly BACKUP_DIR="/var/backups/etcd"
readonly TIMESTAMP=$(date +%Y%m%d-%H%M%S)
readonly BACKUP_FILE="etcd-snapshot-${TIMESTAMP}.db"
readonly S3_BUCKET="${S3_BUCKET:-enterprise-k8s-backups}"
readonly RETENTION_DAYS="${RETENTION_DAYS:-30}"

# Colors
readonly GREEN='\033[0;32m'
readonly RED='\033[0;31m'
readonly NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Create backup directory
mkdir -p "${BACKUP_DIR}"

# Take etcd snapshot
log_info "Taking etcd snapshot..."
if command -v etcdctl &> /dev/null; then
    etcdctl snapshot save "${BACKUP_DIR}/${BACKUP_FILE}" \
        --endpoints=https://127.0.0.1:2379 \
        --cacert=/etc/kubernetes/pki/etcd/ca.crt \
        --cert=/etc/kubernetes/pki/etcd/server.crt \
        --key=/etc/kubernetes/pki/etcd/server.key
else
    log_info "Using kubectl to backup..."
    # Alternative: backup via API
fi

# Compress backup
gzip "${BACKUP_DIR}/${BACKUP_FILE}"
readonly COMPRESSED_FILE="${BACKUP_FILE}.gz"

# Upload to S3
log_info "Uploading to S3..."
aws s3 cp "${BACKUP_DIR}/${COMPRESSED_FILE}" \
    "s3://${S3_BUCKET}/etcd-backups/${COMPRESSED_FILE}"

# Cleanup old backups
log_info "Cleaning up backups older than ${RETENTION_DAYS} days..."
aws s3 ls "s3://${S3_BUCKET}/etcd-backups/" | \
    awk '{print $4}' | \
    while read -r file; do
        file_date=$(echo "$file" | grep -oP '\d{8}' || true)
        if [[ -n "$file_date" ]]; then
            file_epoch=$(date -d "$file_date" +%s 2>/dev/null || date -j -f "%Y%m%d" "$file_date" +%s)
            cutoff_epoch=$(date -d "${RETENTION_DAYS} days ago" +%s)
            if [[ "$file_epoch" -lt "$cutoff_epoch" ]]; then
                aws s3 rm "s3://${S3_BUCKET}/etcd-backups/${file}"
            fi
        fi
    done

# Cleanup local files
rm -f "${BACKUP_DIR}/${COMPRESSED_FILE}"

log_info "Backup completed: ${COMPRESSED_FILE}"

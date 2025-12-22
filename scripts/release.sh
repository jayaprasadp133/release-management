#!/bin/bash

# ===============================
# ENTERPRISE RELEASE CONTROLLER
# ===============================

VERSION=$1
SSH_USER="ubuntu"
APP_DIR="app"
AUDIT_LOG="audit/release_audit.log"

DEV_IP="DEV_IP_HERE"
QA_IP="QA_IP_HERE"
PROD_IP="PROD_IP_HERE"

if [ -z "$VERSION" ]; then
  echo "Usage: ./release.sh v1.0.0"
  exit 1
fi

PACKAGE="release_${VERSION}.tar.gz"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

echo "📦 Packaging application"
tar -czf $PACKAGE $APP_DIR

CHECKSUM=$(sha256sum $PACKAGE | awk '{print $1}')

echo "➡ Deploying to DEV"
scp $PACKAGE $SSH_USER@$DEV_IP:/opt/

echo "🧪 DEV smoke test"
ssh $SSH_USER@$DEV_IP "ls /opt/$PACKAGE"

echo "➡ Promoting to QA"
scp $PACKAGE $SSH_USER@$QA_IP:/opt/

echo "➡ Promoting to PROD"
scp $PACKAGE $SSH_USER@$PROD_IP:/opt/

echo "$TIMESTAMP | Version=$VERSION | Checksum=$CHECKSUM | SUCCESS" >> $AUDIT_LOG

echo "✅ Release $VERSION completed successfully"

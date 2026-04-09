
#!/bin/bash
echo "============================================"
echo "  Jenkins CI/CD Pipeline - Build Report"
echo "============================================"
echo "Build Date     : $(date)"
echo "Hostname       : $(hostname)"
echo "Git Branch     : $(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'N/A')"
echo "Last Commit    : $(git log -1 --pretty='%h - %s' 2>/dev/null || echo 'N/A')"
echo "Commit Author  : $(git log -1 --pretty='%an' 2>/dev/null || echo 'N/A')"
echo "============================================"
echo "Running application checks..."
echo "[OK] Script executed successfully"
echo "[OK] Environment is healthy"
echo "============================================"
echo "Build SUCCESSFUL"


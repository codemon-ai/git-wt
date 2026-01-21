#!/bin/bash
set -e

INSTALL_DIR="${HOME}/.local/bin"
SCRIPT_URL="https://raw.githubusercontent.com/codemon-ai/git-wt/main/git-wt"

echo "Installing git-wt..."

# 설치 디렉토리 생성
mkdir -p "$INSTALL_DIR"

# 스크립트 다운로드
curl -fsSL "$SCRIPT_URL" -o "${INSTALL_DIR}/git-wt"
chmod +x "${INSTALL_DIR}/git-wt"

# PATH 확인
if [[ ":$PATH:" != *":${INSTALL_DIR}:"* ]]; then
  echo ""
  echo "Add this to your shell config (~/.zshrc or ~/.bashrc):"
  echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
fi

echo ""
echo "✓ git-wt installed successfully!"
echo "  Run 'git-wt --help' for usage"

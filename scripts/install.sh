#!/usr/bin/env bash
set -euo pipefail

VERSION="v2"
TARGET_ROOT="${HOME}/Apps"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --version)
      VERSION="$2"
      shift 2
      ;;
    --target)
      TARGET_ROOT="$2"
      shift 2
      ;;
    *)
      echo "Unknown option: $1" >&2
      echo "Usage: $0 [--version v2|v1] [--target <dir>]" >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

LATEST_SRC="${REPO_ROOT}/index.html"
V2_SRC="${REPO_ROOT}/versions/v2-2026-12-07-lmciyu.html"
V1_SRC="${REPO_ROOT}/versions/v1-2026-12-06-shiguangciyu.html"
[[ -f "${LATEST_SRC}" ]] || LATEST_SRC="${V2_SRC}"
[[ -f "${V2_SRC}" ]] || V2_SRC="${LATEST_SRC}"

ACTIVE_DIR="${TARGET_ROOT}/shiguangciyu"
ARCHIVE_DIR="${TARGET_ROOT}/shiguangciyu_全部版本"
mkdir -p "${ACTIVE_DIR}" "${ARCHIVE_DIR}"

cp -f "${V1_SRC}" "${ARCHIVE_DIR}/版本1_初版_2026-12-06.html"
cp -f "${V2_SRC}" "${ARCHIVE_DIR}/版本2_最新体验版_2026-12-07.html"
[[ -f "${REPO_ROOT}/README.md" ]] && cp -f "${REPO_ROOT}/README.md" "${ARCHIVE_DIR}/README.md"

if [[ "${VERSION}" == "v1" ]]; then
  ACTIVE_SRC="${V1_SRC}"
else
  ACTIVE_SRC="${LATEST_SRC}"
fi

ACTIVE_HTML="${ACTIVE_DIR}/拾光词屿.html"
cp -f "${ACTIVE_SRC}" "${ARCHIVE_DIR}/当前部署版_最新体验版.html"
cp -f "${ACTIVE_SRC}" "${ACTIVE_HTML}"

# Create Desktop launcher if Desktop exists
if [[ -d "${HOME}/Desktop" ]]; then
  if [[ "$(uname -s)" == "Darwin" ]]; then
    LAUNCHER="${HOME}/Desktop/拾光词屿.command"
    cat > "${LAUNCHER}" <<EOF
#!/usr/bin/env bash
open "${ACTIVE_HTML}"
EOF
    chmod +x "${LAUNCHER}"
  else
    LAUNCHER="${HOME}/Desktop/拾光词屿.desktop"
    cat > "${LAUNCHER}" <<EOF
[Desktop Entry]
Type=Application
Name=拾光词屿
Comment=拾光词屿 · WORDS & STARS
Exec=xdg-open "${ACTIVE_HTML}"
Terminal=false
EOF
    chmod +x "${LAUNCHER}"
  fi
fi

echo ""
echo "✅ 拾光词屿复刻安装完成！"
echo "  • 当前运行版本 (${VERSION}): ${ACTIVE_HTML}"
echo "  • 历史全部版本留底:        ${ARCHIVE_DIR}"
[[ -n "${LAUNCHER:-}" ]] && echo "  • 桌面快捷方式:            ${LAUNCHER}"

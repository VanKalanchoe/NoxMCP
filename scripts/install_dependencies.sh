#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENDORS_DIR="${ROOT_DIR}/vendors"

if [[ "$(uname -s)" != "Darwin" ]]; then
    echo "WARNING: This script is tailored for macOS (detected $(uname -s)). Continuing anyway..."
fi

mkdir -p "${VENDORS_DIR}"

echo "============================================================================"
echo "Installing NoxMcp dependencies (macOS) into:"
echo "  ${VENDORS_DIR}"
echo "============================================================================"

# ----------------------------------------------------------------------------
# 1. cpp-httplib (header-only)
# ----------------------------------------------------------------------------
HTTPLIB_DIR="${VENDORS_DIR}/cpp-httplib"
if [[ ! -f "${HTTPLIB_DIR}/httplib.h" ]]; then
    echo "[1/2] Cloning cpp-httplib into \"${HTTPLIB_DIR}\"..."
    rm -rf "${HTTPLIB_DIR}"
    git clone --depth 1 https://github.com/yhirose/cpp-httplib.git "${HTTPLIB_DIR}"
else
    echo "[1/2] cpp-httplib already present, skipping."
fi

# ----------------------------------------------------------------------------
# 2. nlohmann/json single header (v3.11.3)
# ----------------------------------------------------------------------------
JSON_DIR="${VENDORS_DIR}/nlohmann"
if [[ ! -f "${JSON_DIR}/json.hpp" ]]; then
    echo "[2/2] Downloading nlohmann/json.hpp into \"${JSON_DIR}\"..."
    mkdir -p "${JSON_DIR}"
    curl -fSL "https://github.com/nlohmann/json/releases/download/v3.11.3/json.hpp" -o "${JSON_DIR}/json.hpp"
else
    echo "[2/2] nlohmann/json.hpp already present, skipping."
fi

echo
echo "All NoxMcp dependencies are ready in \"${VENDORS_DIR}\"."

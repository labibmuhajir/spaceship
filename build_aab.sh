#!/bin/bash

# =====================================================================
# Script Otomatisasi Build Android App Bundle (AAB) Flutter
# =====================================================================

# Hentikan script jika terjadi error
set -e

# Warna untuk output terminal
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Path standar output Flutter AAB
RELEASE_DIR="build/app/outputs/bundle/release"
STANDARD_AAB_PATH="$RELEASE_DIR/app-release.aab"

echo -e "${YELLOW}===============================================${NC}"
echo -e "${GREEN}   Memulai Proses Rilis Android App Bundle     ${NC}"
echo -e "${YELLOW}===============================================${NC}"

# 1. Verifikasi apakah ini direktori proyek Flutter
if [ ! -f "pubspec.yaml" ]; then
    echo -e "${RED}Error: File pubspec.yaml tidak ditemukan.${NC}"
    echo -e "${RED}Pastikan Anda menjalankan script ini dari akar direktori proyek Flutter.${NC}"
    exit 1
fi

# 2. Membersihkan build sebelumnya
echo -e "\n${YELLOW}[1/3] Membersihkan proyek (flutter clean)...${NC}"
flutter clean > /dev/null 2>&1
echo -e "${GREEN}✔ Proyek dibersihkan.${NC}"

# 3. Mengambil dependencies terbaru
echo -e "\n${YELLOW}[2/3] Mengambil dependencies (flutter pub get)...${NC}"
flutter pub get > /dev/null 2>&1
echo -e "${GREEN}✔ Dependencies diperbarui.${NC}"

# 4. Memulai proses Build App Bundle
echo -e "\n${YELLOW}[3/3] Membuat App Bundle rilis (flutter build appbundle)...${NC}"
echo -e "${YELLOW}      Menjalankan build...${NC}"

# Menjalankan build secara langsung agar progress terlihat di terminal
flutter build appbundle --release

# 5. Verifikasi dan buka folder hasil build
if [ -f "$STANDARD_AAB_PATH" ]; then
    echo -e "\n${YELLOW}===============================================${NC}"
    echo -e "${GREEN}🎉 PROSES SELESAI SUKSES!${NC}"
    echo -e "${YELLOW}===============================================${NC}"
    echo -e "${GREEN}File AAB tersimpan di:${NC}"
    echo -e "${CYAN}$(pwd)/$STANDARD_AAB_PATH${NC}"
    echo -e "${YELLOW}===============================================${NC}"
    
    # Membuka folder tempat AAB disimpan (Linux/macOS)
    if command -v open &> /dev/null; then
        open "$RELEASE_DIR"
    elif command -v xdg-open &> /dev/null; then
        xdg-open "$RELEASE_DIR"
    fi
else
    echo -e "${RED}Error: File AAB tidak ditemukan di path standar: $STANDARD_AAB_PATH${NC}"
    exit 1
fi
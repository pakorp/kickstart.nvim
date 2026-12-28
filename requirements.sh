#!/bin/bash
set -e

echo "=== Neovim Configuration Setup ==="

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# 1. System dependencies (nvim itself is installed separately to /usr/local/bin)
echo -e "${GREEN}[1/5] Installing system dependencies...${NC}"
sudo apt update
sudo apt install -y ripgrep xclip fd-find git curl build-essential unzip python3-pynvim npm python3-venv

# 2. Node.js provider (optional)
echo -e "${GREEN}[2/5] Installing Node.js neovim package...${NC}"
if command -v npm &> /dev/null; then
    sudo npm install -g neovim
    echo -e "${GREEN}✓ Node.js provider installed${NC}"
else
    echo -e "${YELLOW}⚠ npm not found, skipping Node.js provider${NC}"
fi

# 3. Sanity check: nvim version
echo -e "${GREEN}[3/5] Checking nvim...${NC}"
if command -v nvim &> /dev/null; then
    nvim --version | head -1
else
    echo -e "${RED}✗ nvim not found in PATH${NC}"
fi

# 4. Clipboard
echo -e "${GREEN}[4/5] Verifying clipboard support...${NC}"
if command -v xclip &> /dev/null && echo "test" | xclip -selection clipboard && xclip -o -selection clipboard | grep -q "test"; then
    echo -e "${GREEN}✓ Clipboard working${NC}"
else
    echo -e "${RED}✗ Clipboard test failed${NC}"
fi

# 5. Health check
echo -e "${GREEN}[5/5] Running neovim health check...${NC}"
nvim --headless "+checkhealth" "+w! /tmp/nvim-health.log" +qa > /dev/null 2>&1 || true

echo ""
echo -e "${GREEN}=== Setup Complete! ===${NC}"
echo ""
echo "Next steps:"
echo "1. Review health check: less /tmp/nvim-health.log"
echo "2. Open nvim and let lazy.nvim install plugins"
echo "3. Run :checkhealth inside nvim to verify"

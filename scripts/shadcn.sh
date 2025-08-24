#!/bin/bash

# shadcn.sh - Wrapper script for shadcn/ui that handles tsconfig.json temporarily
# Usage: ./shadcn.sh <command> [component]
# Example: ./shadcn.sh add sidebar

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to cleanup tsconfig.json from root
cleanup() {
    if [ -f "tsconfig.json" ]; then
        echo -e "${YELLOW}Cleaning up tsconfig.json from root...${NC}"
        rm tsconfig.json
        echo -e "${GREEN}Cleanup complete.${NC}"
    fi
}

# Function to copy tsconfig.json to root
setup() {
    if [ ! -f "config/tsconfig.json" ]; then
        echo -e "${RED}Error: config/tsconfig.json not found!${NC}"
        exit 1
    fi
    
    echo -e "${YELLOW}Copying tsconfig.json to root...${NC}"
    cp config/tsconfig.json tsconfig.json
    echo -e "${GREEN}tsconfig.json copied to root.${NC}"
}

# Trap to ensure cleanup happens even if script exits unexpectedly
trap cleanup EXIT

# Check if command is provided
if [ $# -eq 0 ]; then
    echo -e "${RED}Error: No command provided${NC}"
    echo "Usage: $0 <command> [component]"
    echo "Examples:"
    echo "  $0 add sidebar"
    echo "  $0 add button"
    echo "  $0 init"
    exit 1
fi

# Setup tsconfig.json in root
setup

# Run the shadcn command
echo -e "${YELLOW}Running: bunx shadcn@latest $@${NC}"
bunx shadcn@latest "$@"

# Cleanup will happen automatically via trap
echo -e "${GREEN}Command completed successfully!${NC}"


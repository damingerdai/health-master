#!/bin/sh
set -eu

sha=$(git rev-parse --short HEAD)

backend_image="health-master:${sha}"
frontend_image="health-master-web:${sha}"

# Colors
GREEN='\033[1;32m'
CYAN='\033[1;36m'
BOLD='\033[1m'
RESET='\033[0m'

printf "\n${CYAN}[1/2] Building backend image...${RESET}\n\n"
podman build -t "${backend_image}" .

printf "\n${CYAN}[2/2] Building frontend image...${RESET}\n\n"
podman build -f web/Containerfile -t "${frontend_image}" ./web/

printf "\n${GREEN}✓ All images built successfully!${RESET}\n"
printf "${BOLD}────────────────────────────────────────${RESET}\n\n"

printf "${GREEN}%s${RESET}\n" "${backend_image}"
printf "${GREEN}%s${RESET}\n" "${frontend_image}"

printf "\n${BOLD}────────────────────────────────────────${RESET}\n"

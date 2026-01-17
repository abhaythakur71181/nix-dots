#!/usr/bin/env bash
# Helper script to rebuild a specific user's Home Manager configuration
# Usage: ./switch-user.sh <username>
# Example: ./switch-user.sh tuf

if [ -z "$1" ]; then
    echo "Usage: $0 <username>"
    echo "Available users: tuf, pc"
    exit 1
fi

USERNAME=$1
FLAKE_PATH="$(dirname "$(dirname "$(readlink -f "$0")")")"

echo "Rebuilding Home Manager configuration for user: $USERNAME"
echo "Flake path: $FLAKE_PATH"

# Switch to the user and run home-manager switch
sudo -u "$USERNAME" home-manager switch --flake "$FLAKE_PATH#users.$USERNAME"

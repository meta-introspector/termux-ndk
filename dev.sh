#!/usr/bin/env bash

echo "Choose a development shell to enter:"
echo "1. Default (general development environment)"
echo "2. Build (environment for running build.sh)"
echo "3. GL2 (environment for GL2 example)"
echo "4. GL3 (environment for GL3 example)"
echo "5. Rust Example (environment for Rust example)"
read -p "Enter your choice (1-5): " choice

case $choice in
    1)
        echo "Entering default development shell..."
        nix develop
        ;;
    2)
        echo "Entering build development shell..."
        nix develop .#build
        ;;
    3)
        echo "Entering GL2 development shell..."
        nix develop .#gl2
        ;;
    4)
        echo "Entering GL3 development shell..."
        nix develop .#gl3
        ;;
    5)
        echo "Entering Rust Example development shell..."
        nix develop .#rust-example
        ;;
    *)
        echo "Invalid choice. Exiting."
        ;;
esac
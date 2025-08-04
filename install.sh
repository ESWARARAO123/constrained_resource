#!/bin/bash

# RHEL Resource Manager - Installation Script
# This script installs the required dependencies and sets up the environment

echo "🚀 Installing RHEL Resource Manager..."

# Check if Python 3 is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.6+ first."
    exit 1
fi

echo "✅ Python 3 found: $(python3 --version)"

# Install pip if not available
if ! command -v pip3 &> /dev/null; then
    echo "📦 Installing pip3..."
    if command -v yum &> /dev/null; then
        sudo yum install -y python3-pip
    elif command -v dnf &> /dev/null; then
        sudo dnf install -y python3-pip
    elif command -v apt &> /dev/null; then
        sudo apt update && sudo apt install -y python3-pip
    else
        echo "❌ Package manager not found. Please install pip3 manually."
        exit 1
    fi
fi

echo "✅ pip3 found: $(pip3 --version)"

# Install required packages
echo "📦 Installing required packages..."
pip3 install -r requirements.txt

# Set up SSH keys (optional)
echo ""
echo "🔑 Setting up SSH keys for remote server access..."
echo "This is optional but recommended for multi-server monitoring."
read -p "Do you want to set up SSH keys now? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    python3 setup_ssh_keys.py
fi

# Test the installation
echo ""
echo "🧪 Testing installation..."
python3 test_enhanced_server_discovery.py

echo ""
echo "🎉 Installation completed!"
echo ""
echo "📋 Next steps:"
echo "1. Start the web dashboard: python3 web_dashboard.py"
echo "2. Open browser and go to: http://localhost:8005"
echo "3. Use the settings button to discover and connect to servers"
echo ""
echo "📚 For more information, see README.md" 
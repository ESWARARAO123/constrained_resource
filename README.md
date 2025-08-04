# RHEL Resource Manager - Clean Version

A comprehensive system monitoring and management tool for RHEL servers with multi-server support, real-time monitoring, and web dashboard.

## 🚀 Quick Start

### Prerequisites
- Python 3.6+
- RHEL/CentOS 7+ or similar Linux distribution
- SSH access to remote servers (optional)

### Installation
```bash
# Clone or download the project
cd clean_manager_lev1

# Install required packages
pip3 install psutil

# Set up SSH keys for remote server access (optional)
python3 setup_ssh_keys.py
```

### Running the Application

#### 1. Web Dashboard (Recommended)
```bash
# Start the web dashboard
python3 web_dashboard.py --port 8005

# Open browser and go to: http://localhost:8005
```

#### 2. Command Line Interface
```bash
# Main CLI interface
python3 main.py --help

# Quick status check
python3 main.py --quick-status

# Multi-server monitoring
python3 main.py --multi-server-gui
```

#### 3. Test Server Discovery
```bash
# Test enhanced server discovery
python3 test_enhanced_server_discovery.py
```

## 📁 Project Structure

```
clean_manager_lev1/
├── README.md                           # This documentation file
├── web_dashboard.py                    # Main web dashboard application
├── main.py                             # Command line interface
├── setup_ssh_keys.py                   # SSH key setup utility
├── test_enhanced_server_discovery.py   # Test script for server discovery
├── .gitignore                          # Git ignore file
├── core/                               # Core functionality modules
│   ├── __init__.py
│   ├── server_discovery.py             # Server discovery and SSH management
│   ├── system_monitor.py               # System monitoring utilities
│   ├── resource_manager.py             # Resource management
│   ├── alert_manager.py                # Alert system
│   ├── cgroup_manager.py               # Cgroup management
│   ├── network_discovery.py            # Network discovery
│   └── systemd_manager.py              # Systemd service management
├── utils/                              # Utility modules
│   ├── __init__.py
│   ├── network_utils.py                # Network utilities
│   ├── network_scanner.py              # Network scanning
│   ├── quick_network_scanner.py        # Quick network scanning
│   ├── network_cli.py                  # Network CLI tools
│   └── cli_tool.py                     # General CLI utilities
└── config/                             # Configuration files
    ├── __init__.py
    ├── settings.py                     # Application settings
    └── server_config.py                # Server configuration
```

## 🔧 File Descriptions

### Main Application Files

#### `web_dashboard.py`
- **Purpose**: Main web-based dashboard application
- **Features**: 
  - Real-time system monitoring
  - Multi-server support
  - Interactive charts and graphs
  - Server discovery and management
  - SSH connection management
- **Usage**: `python3 web_dashboard.py --port 8005`

#### `main.py`
- **Purpose**: Command-line interface for the resource manager
- **Features**:
  - Multiple operation modes (GUI, CLI, service)
  - Quick status checks
  - Multi-server monitoring
  - Data generation and chart creation
- **Usage**: `python3 main.py --help`

### Core Modules (`core/`)

#### `server_discovery.py`
- **Purpose**: Discovers and manages SSH connections to remote servers
- **Features**:
  - Network scanning for servers
  - SSH connection management
  - Real-time system information retrieval
  - Disk and process monitoring for remote servers
- **Key Methods**:
  - `scan_network()`: Scan network for servers
  - `connect_to_server()`: Establish SSH connection
  - `_get_system_info()`: Get detailed system information

#### `system_monitor.py`
- **Purpose**: System monitoring utilities
- **Features**: CPU, memory, disk, and network monitoring

#### `resource_manager.py`
- **Purpose**: Resource management and control
- **Features**: Process management, resource allocation

#### `alert_manager.py`
- **Purpose**: Alert system for monitoring thresholds
- **Features**: Customizable alerts for system metrics

### Utility Modules (`utils/`)

#### `network_utils.py`
- **Purpose**: Network utility functions
- **Features**:
  - IP address detection
  - Network range discovery
  - Server connectivity testing

#### `network_scanner.py`
- **Purpose**: Network scanning functionality
- **Features**: Port scanning, service detection

#### `quick_network_scanner.py`
- **Purpose**: Fast network scanning for server discovery
- **Features**: Quick SSH-accessible server detection

### Configuration (`config/`)

#### `settings.py`
- **Purpose**: Application-wide settings and configuration
- **Features**: Configurable monitoring intervals, thresholds

#### `server_config.py`
- **Purpose**: Server-specific configuration
- **Features**: SSH settings, server lists

### Utility Scripts

#### `setup_ssh_keys.py`
- **Purpose**: Set up SSH key authentication for remote servers
- **Features**:
  - Generate SSH keys
  - Copy keys to remote servers
  - Test SSH connectivity
- **Usage**: `python3 setup_ssh_keys.py`

#### `test_enhanced_server_discovery.py`
- **Purpose**: Test the enhanced server discovery functionality
- **Features**:
  - Test SSH connections
  - Verify system information retrieval
  - Test disk and process monitoring
- **Usage**: `python3 test_enhanced_server_discovery.py`

## 🌟 Key Features

### 1. Web Dashboard
- **Real-time Monitoring**: Live updates every 5 seconds
- **Multi-server Support**: Monitor multiple servers simultaneously
- **Interactive Charts**: CPU, memory, and disk usage over time
- **Server Management**: Add, remove, and manage server connections
- **Network Discovery**: Automatic server discovery in your network

### 2. Server Discovery
- **Network Scanning**: Automatically find servers in your network
- **SSH Management**: Secure connections to remote servers
- **Real-time Data**: Live system information from remote servers
- **Enhanced Monitoring**: Disk partitions and process lists

### 3. System Monitoring
- **Resource Usage**: CPU, memory, disk, and network monitoring
- **Process Management**: Top processes by resource usage
- **Alert System**: Customizable alerts for high resource usage
- **Historical Data**: Track resource usage over time

## 🔗 Usage Examples

### Basic Monitoring
```bash
# Start web dashboard
python3 web_dashboard.py

# Check quick status
python3 main.py --quick-status
```

### Multi-Server Setup
```bash
# Set up SSH keys first
python3 setup_ssh_keys.py

# Test server discovery
python3 test_enhanced_server_discovery.py

# Start multi-server monitoring
python3 main.py --multi-server-gui
```

### Web Dashboard Features
1. **Open Dashboard**: Navigate to `http://localhost:8005`
2. **Add Servers**: Click "⚙️ Settings" → "🔍 Network Discovery" → "Scan Network"
3. **Connect to Servers**: Click "🔗 Connect" on discovered servers
4. **Switch Servers**: Use the server selector dropdown to switch between servers
5. **View Real-time Data**: Monitor CPU, memory, disk, and processes

## 🛠️ Troubleshooting

### Common Issues

#### SSH Connection Problems
```bash
# Test SSH connectivity
python3 setup_ssh_keys.py

# Check if server is reachable
ping <server_ip>

# Test SSH manually
ssh root@<server_ip>
```

#### Dashboard Not Loading
```bash
# Check if port is available
netstat -tulpn | grep 8005

# Try different port
python3 web_dashboard.py --port 8006
```

#### Missing Dependencies
```bash
# Install required packages
pip3 install psutil

# For development
pip3 install -r requirements.txt
```

## 📊 Monitoring Data

The application collects and displays:
- **CPU Usage**: Real-time CPU utilization
- **Memory Usage**: RAM usage and availability
- **Disk Usage**: Storage usage and partitions
- **Network**: Network interface statistics
- **Processes**: Top processes by resource usage
- **System Info**: Hostname, platform, uptime
- **Load Average**: System load over time

## 🔒 Security Considerations

- SSH keys are used for secure remote connections
- No passwords are stored in plain text
- Network scanning is limited to specified ranges
- All connections use secure protocols

## 📝 Configuration

### Server Configuration
Edit `config/server_config.py` to modify:
- Default SSH username
- Network ranges to scan
- Connection timeouts
- Monitoring intervals

### Application Settings
Edit `config/settings.py` to modify:
- Dashboard refresh intervals
- Alert thresholds
- Logging levels
- Data retention settings

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📄 License

This project is open source and available under the MIT License.

## 🆘 Support

For issues and questions:
1. Check the troubleshooting section
2. Review the logs for error messages
3. Test individual components
4. Create an issue with detailed information

---

**Happy Monitoring! 🚀** 
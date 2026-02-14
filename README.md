# Wi-Fi Inventory Lab

A simple web-based tool for Windows to display saved Wi-Fi network information, including passwords, in an easy-to-use interface.

## Description

This project provides a "Wi-Fi Inventory Lab" that scans for all saved Wi-Fi profiles on a Windows machine and displays them in a searchable and exportable table. The data includes the SSID, password, authentication method, and cipher type.

The tool is designed for local use and runs a simple web server to present the information in a browser. The Wi-Fi data is automatically refreshed every 30 seconds.

## How to Use

### Prerequisites

*   Windows operating system
*   PowerShell
*   Python 3.x

### Launching the Lab

1.  Clone or download this repository.
2.  Navigate to the project directory in your terminal.
3.  Run the `launch-lab.bat` script by double-clicking it or by typing `launch-lab.bat` in your command prompt.

This will:
1.  Start a script to automatically refresh the Wi-Fi data every 30 seconds.
2.  Launch a local Python web server.
3.  Open the Wi-Fi Inventory Lab in your default web browser at `http://localhost:8000`.

### Features

*   **View Wi-Fi Profiles**: See a list of all saved Wi-Fi networks.
*   **Search**: Instantly filter the list by SSID.
*   **Export**: Download the current view as a CSV file.
*   **Auto-Refresh**: The underlying data is updated every 30 seconds. Click the "Refresh Data" button in the UI to load the latest data.

## Project Components

*   `launch-lab.bat`: The main script to start the entire application.
*   `get-wifi-data.ps1`: A PowerShell script that uses `netsh` to retrieve saved Wi-Fi profiles and passwords, outputting them to `wifi-data.json`.
*   `auto-refresh.ps1`: A PowerShell script that runs `get-wifi-data.ps1` in a loop every 30 seconds to keep the data fresh.
*   `index.html`: The single-page web interface that displays the data from `wifi-data.json`.
*   `server.ps1`: An alternative PowerShell-based web server. Note that `launch-lab.bat` uses a simpler Python server by default.
*   `wifi-data.json`: The file containing the Wi-Fi data (created at runtime).

## Disclaimer

This tool is intended for educational and personal use on your own computer. It retrieves and displays saved Wi-Fi passwords, which is sensitive information. Be responsible and do not use this tool on any computer without explicit permission from its owner.
# WIFI

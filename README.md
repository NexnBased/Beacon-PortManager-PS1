# Beacon - Windows Port Inspector

Beacon is a lightweight PowerShell utility for checking network ports, viewing active connections, and identifying the processes using them.

It provides a simpler way to inspect network activity on Windows without having to work directly with commands like `netstat` or `Get-NetTCPConnection`.

## Features

- **List ports:** View listening TCP and UDP ports, with options to filter by protocol or port number.
- **Check ports:** Check whether a specific port is in use and view its binding address and state.
- **Process details:** Find the PID, process name, and command line associated with a port.
- **Modular structure:** Separate modules for network queries, process information, validation, and output.
- **Colored output:** Uses terminal colors to make results easier to read.

## Requirements

- Windows 10, Windows 11, or Windows Server 2016 and newer.
- PowerShell 5.1 or PowerShell 7+.
- Administrator privileges are recommended for retrieving complete process information.

Some process details may be unavailable when running without elevated privileges.

## Installation

1. Clone the repository:

   ```powershell
   git clone https://github.com/NexnBased/Beacon-PortManager-PS1.git
   cd Beacon-PortManager-PS1
   ```

2. If you downloaded the project as a ZIP, unblock the main script:

   ```powershell
   Unblock-File -Path .\Beacon.ps1
   ```

3. If script execution is disabled on your system, update the execution policy:

   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

## Usage

Run the script from PowerShell:

```powershell
.\Beacon.ps1 <command> [arguments]
```

### Commands

| Command          | Description                                |
| :--------------- | :----------------------------------------- |
| `list`           | List currently listening ports.            |
| `check <port>`   | Check whether a specific port is in use.   |
| `process <port>` | Show details about processes using a port. |
| `help`           | Display the help menu.                     |
| `version`        | Display the current version.               |

### List options

| Option         | Description                            |
| :------------- | :------------------------------------- |
| `--tcp`        | Show only TCP ports.                   |
| `--udp`        | Show only UDP ports.                   |
| `--all`        | Show both TCP and UDP ports (default). |
| `--port <num>` | Filter results by port number.         |

## Examples

List all listening TCP ports:

```powershell
.\Beacon.ps1 list --tcp
```

Check whether port 8080 is in use:

```powershell
.\Beacon.ps1 check 8080
```

View the process using port 3000:

```powershell
.\Beacon.ps1 process 3000
```

This includes the process name, PID, command line, and socket state.

List only entries using port 443:

```powershell
.\Beacon.ps1 list --port 443
```

## Project Structure

```text
Beacon-PortManager-PS1/
├── Beacon.ps1
├── README.md
├── .gitignore
└── src/
    ├── core/
    │   ├── Network.ps1
    │   ├── Processes.ps1
    │   ├── Validation.ps1
    │   └── Output.ps1
    └── commands/
        ├── List.ps1
        ├── Check.ps1
        ├── Process.ps1
        └── Help.ps1
```

### Core modules

- `Network.ps1` - Handles network connection and port queries.
- `Processes.ps1` - Retrieves process information.
- `Validation.ps1` - Validates input and port numbers.
- `Output.ps1` - Handles terminal output and formatting.

### Command modules

Each command has its own file, keeping the main script responsible for loading modules and handling command execution.

## Troubleshooting

**Process information is missing**

Try running PowerShell as Administrator. Some process details may not be accessible with standard permissions.

**Script execution is disabled**

Run the following command to allow locally created and trusted scripts:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**Invalid port number**

Port numbers must be integers between `1` and `65535`.

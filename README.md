# Beacon - Windows Port Inspector

Beacon is a lightweight PowerShell utility for checking network ports, viewing active connections, and identifying the processes using them.

## Features

- **List ports:**
- **Check ports:**
- **Process details:**
- **Modular structure:**
- **Standalone build:**
- **Colored output:**

## Requirements

- Windows 10, Windows 11.
- PowerShell 5.1 or PowerShell 7+.
- Administrator privileges are recommended.
Some process details may be unavailable when running without elevated privileges.

## Installation

1. Clone the repository:

   ```powershell
   git clone https://github.com/NexnBased/Beacon-PortManager-PS1.git
   cd Beacon-PortManager-PS1
   ```

2. If you downloaded the project as a ZIP, unblock the scripts:

   ```powershell
   Unblock-File -Path .\Beacon.ps1
   ```

3. If script execution is disabled on your system, update the execution policy:

   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

## Building

Beacon uses separate source files during development. The build script combines them into a single standalone `Beacon.ps1`.

To build Beacon, run:

```powershell
.\build.ps1
```

The generated script is placed in the project root and can be used independently of the `src/` directory.

**Note:** Changes should be made in the source files inside `src/`. Run the build script again whenever you want to update the standalone version.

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

View the processes using port 3000:

```powershell
.\Beacon.ps1 process 3000
```

This includes the process name, PID, command line, and associated sockets.

List only entries using port 443:

```powershell
.\Beacon.ps1 list --port 443
```

### Core modules

- `Network.ps1` - Handles network connection and port queries.
- `Processes.ps1` - Retrieves process information.
- `Validation.ps1` - Validates input and port numbers.
- `Output.ps1` - Handles terminal output and formatting.

### Command modules

- `List.ps1` - Handles port listing and filtering.
- `Check.ps1` - Checks whether a port is in use.
- `Process.ps1` - Displays information about processes associated with a port.
- `Help.ps1` - Displays command usage and available options.

### Build files

- `EntryPoint.ps1` - Handles command selection and script execution.
- `build.ps1` - Combines the source files into the standalone `Beacon.ps1`.

# SessionStart check for the SolidCraft desktop app that the solidcraft-live
# MCP server drives. The app only accepts that connection when it runs with
# its control port open. Starts the app when it is not running; when it runs
# without the port, only reports it. Output lands in the session context.
# Always exits 0 - never blocks the session.

$ErrorActionPreference = 'SilentlyContinue'
$port = 7878
$root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$exe = Join-Path $root 'solidcraft\solidcraft.exe'

function Test-ControlPort {
    $client = New-Object System.Net.Sockets.TcpClient
    try {
        $pending = $client.BeginConnect('127.0.0.1', $port, $null, $null)
        if (-not $pending.AsyncWaitHandle.WaitOne(400)) { return $false }
        $client.EndConnect($pending)
        return $client.Connected
    } catch {
        return $false
    } finally {
        $client.Close()
    }
}

if (Test-ControlPort) { exit 0 }

if (-not (Test-Path $exe)) {
    Write-Output "[SOLIDCRAFT] App not found at $exe - solidcraft-live cannot work. Report it."
    exit 0
}

if (Get-Process solidcraft) {
    Write-Output "[SOLIDCRAFT] The app is running WITHOUT control port $port - solidcraft-live cannot reach it. Ask Atomi to close it and start it as: solidcraft.exe --control $port"
    exit 0
}

Start-Process -FilePath $exe -ArgumentList '--control', $port -WorkingDirectory $root
$deadline = (Get-Date).AddSeconds(8)
while ((Get-Date) -lt $deadline) {
    if (Test-ControlPort) {
        Write-Output "[SOLIDCRAFT] App was not running - started it with control port $port. If the solidcraft-live tools are missing in this session, ask Atomi to reconnect via /mcp."
        exit 0
    }
    Start-Sleep -Milliseconds 300
}
Write-Output "[SOLIDCRAFT] Started the app but control port $port did not open within 8s - solidcraft-live is likely DOWN. Say so before modelling."
exit 0
